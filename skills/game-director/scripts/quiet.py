"""Runs a program without a window on the user's screen: a window station of its own on Windows, Xvfb on Linux.
macOS has neither, so there the window shows. Ask can_hide() first."""
import os, shutil, signal, subprocess, sys, time


def can_hide():
    return sys.platform == "win32" or (sys.platform.startswith("linux") and shutil.which("xvfb-run") is not None)


def run(command, seconds, log, env=None):
    """Returns the exit code, or 124 when the time is up. Output goes to the open file `log`."""
    if sys.platform == "win32":
        return _windows(command, seconds, log, env)
    if can_hide():
        x11 = [] if "--headless" in command else ["--display-driver", "x11"]  # Godot would rather open a window on the Wayland desktop
        command = ["xvfb-run", "-a", "-s", "-screen 0 1920x1080x24", command[0], *x11, *command[1:]]
        env = {**(env or os.environ), "WAYLAND_DISPLAY": "none"}  # and it may not fall back to it either
    p = subprocess.Popen(command, stdout=log, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, env=env, start_new_session=True)
    try:
        return p.wait(seconds)
    except subprocess.TimeoutExpired:
        return 124
    finally:  # the whole group: xvfb-run alone would leave the game running
        for how in (signal.SIGTERM, signal.SIGKILL):
            try:
                os.killpg(p.pid, how)
                p.wait(5)
            except (OSError, subprocess.TimeoutExpired):
                pass


def _windows(command, seconds, log, env):
    import ctypes, msvcrt
    from ctypes import wintypes as w
    k = ctypes.WinDLL("kernel32", use_last_error=True)
    u = ctypes.WinDLL("user32", use_last_error=True)

    class StartupInfo(ctypes.Structure):
        _fields_ = [("cb", w.DWORD), ("r1", w.LPWSTR), ("desktop", w.LPWSTR), ("title", w.LPWSTR), *[(f"n{i}", w.DWORD) for i in range(7)],
                    ("flags", w.DWORD), ("show", w.WORD), ("r2", w.WORD), ("r3", ctypes.c_void_p),
                    ("stdin", w.HANDLE), ("stdout", w.HANDLE), ("stderr", w.HANDLE)]

    class ProcessInfo(ctypes.Structure):
        _fields_ = [("process", w.HANDLE), ("thread", w.HANDLE), ("pid", w.DWORD), ("tid", w.DWORD)]

    class JobLimits(ctypes.Structure):
        _fields_ = [("times", ctypes.c_int64 * 2), ("flags", w.DWORD), ("sizes", ctypes.c_size_t * 2), ("active", w.DWORD), ("affinity", ctypes.c_size_t),
                    ("priority", w.DWORD), ("scheduling", w.DWORD), ("io", ctypes.c_uint64 * 6), ("memory", ctypes.c_size_t * 4)]

    def need(ok):
        if not ok:
            raise ctypes.WinError(ctypes.get_last_error())
        return ok

    u.CreateDesktopW.restype = u.CreateWindowStationW.restype = u.GetProcessWindowStation.restype = k.CreateJobObjectW.restype = w.HANDLE
    u.CreateWindowStationW.argtypes = [w.LPCWSTR, w.DWORD, w.DWORD, ctypes.c_void_p]
    u.SetProcessWindowStation.argtypes = [w.HANDLE]
    u.GetUserObjectInformationW.argtypes = [w.HANDLE, ctypes.c_int, ctypes.c_void_p, w.DWORD, ctypes.c_void_p]
    u.CreateDesktopW.argtypes = [w.LPCWSTR, w.LPCWSTR, ctypes.c_void_p, w.DWORD, w.DWORD, ctypes.c_void_p]
    k.CreateJobObjectW.argtypes = [ctypes.c_void_p, w.LPCWSTR]
    k.SetInformationJobObject.argtypes = [w.HANDLE, ctypes.c_int, ctypes.c_void_p, w.DWORD]
    k.AssignProcessToJobObject.argtypes = [w.HANDLE, w.HANDLE]
    k.SetHandleInformation.argtypes = [w.HANDLE, w.DWORD, w.DWORD]
    k.ResumeThread.argtypes = k.CloseHandle.argtypes = [w.HANDLE]
    k.TerminateProcess.argtypes = [w.HANDLE, w.UINT]
    k.WaitForSingleObject.argtypes = [w.HANDLE, w.DWORD]
    k.GetExitCodeProcess.argtypes = [w.HANDLE, ctypes.POINTER(w.DWORD)]
    k.CreateProcessW.argtypes = [w.LPCWSTR, w.LPWSTR, ctypes.c_void_p, ctypes.c_void_p, w.BOOL, w.DWORD, ctypes.c_wchar_p, w.LPCWSTR,
                                 ctypes.POINTER(StartupInfo), ctypes.POINTER(ProcessInfo)]
    # A desktop of its own is not enough: a game there that captures the mouse still locks the real pointer.
    # A window station of its own has no pointer and no clipboard to share.
    mine = u.GetProcessWindowStation()
    station = need(u.CreateWindowStationW(None, 0, 0x37F, None))  # both calls open it when it exists
    name = ctypes.create_unicode_buffer(200)
    need(u.GetUserObjectInformationW(station, 2, name, 400, None))
    need(u.SetProcessWindowStation(station))
    try:
        need(u.CreateDesktopW("game_director", None, None, 0, 0x10000000, None))
    finally:
        u.SetProcessWindowStation(mine)
    job = need(k.CreateJobObjectW(None, None))
    # everything started here ends when this script ends, and works below the user's own programs (Godot would raise itself above them)
    limits = JobLimits(flags=0x2000 | 0x20, priority=0x4000)
    need(k.SetInformationJobObject(job, 9, ctypes.byref(limits), ctypes.sizeof(limits)))
    block = "".join(f"{a}={b}\0" for a, b in sorted((env or os.environ).items(), key=lambda p: p[0].upper())) + "\0"
    info, made = StartupInfo(cb=ctypes.sizeof(StartupInfo), desktop=f"{name.value}\\game_director", flags=0x100), ProcessInfo()
    with open("NUL") as nul:
        info.stdin, info.stdout, info.stderr = (msvcrt.get_osfhandle(f.fileno()) for f in (nul, log, log))
        for h in (info.stdin, info.stdout):
            need(k.SetHandleInformation(h, 1, 1))
        # suspended until it is in the job, no console window, own environment
        need(k.CreateProcessW(None, subprocess.list2cmdline(command), None, None, True, 0x4 | 0x08000000 | 0x400, block, None, ctypes.byref(info), ctypes.byref(made)))
    try:
        if not k.AssignProcessToJobObject(job, made.process):
            k.TerminateProcess(made.process, 1)
            need(False)
        k.ResumeThread(made.thread)
        end = time.time() + seconds
        while k.WaitForSingleObject(made.process, 250) == 0x102:  # short waits, so Ctrl+C works
            if time.time() > end:
                return 124
        code = w.DWORD()
        k.GetExitCodeProcess(made.process, ctypes.byref(code))
        return code.value
    finally:
        k.CloseHandle(job)

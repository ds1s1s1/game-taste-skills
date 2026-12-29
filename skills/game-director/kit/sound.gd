extends Node
## Plays the files that make_sounds.py writes, or your own. Add as an autoload named "Sound".
##   Sound.play("hit", enemy)        a random variation, slightly different each time, from where the enemy is
##   Sound.place("rain", "room")     what this place sounds like: one or two loops from the folder; crossfades from the last place
##   Sound.music("night")            crossfades; Sound.music("") lets it go
##   Sound.duck(3.0)                 pulls music and place down, for a line that matters
##   Sound.hush(2.0)                 takes everything away for a moment: the strongest sound there is
## Files: res://audio/<name>.wav or <name>_1.wav, <name>_2.wav ... and res://audio/music_<name>.wav (.ogg works too)

const FOLDER := "res://audio/"
const BUSES := ["Effects", "Place", "Music", "Voice"]

var _files := {}
var _last := {}
var _when := {}
var _beds: Array[AudioStreamPlayer] = []
var _song: AudioStreamPlayer
var _song_name := ""
var _ducking := 0.0


func _ready() -> void:
	process_mode = PROCESS_MODE_ALWAYS
	for b in BUSES:
		if AudioServer.get_bus_index(b) < 0:
			AudioServer.add_bus()
			AudioServer.set_bus_name(AudioServer.bus_count - 1, b)
			AudioServer.set_bus_send(AudioServer.bus_count - 1, "Master")
	var guard := AudioEffectHardLimiter.new()
	guard.ceiling_db = -1.0
	AudioServer.add_bus_effect(0, guard)
	for f in ResourceLoader.list_directory(FOLDER):
		if f.get_extension() in ["wav", "ogg", "mp3"]:
			var base := f.get_basename()
			var tail := base.get_slice("_", base.get_slice_count("_") - 1)
			var key := base.trim_suffix("_" + tail) if tail.is_valid_int() else base
			if not _files.has(key):
				_files[key] = []
			_files[key].append(FOLDER + f)


func has(what: String) -> bool:
	return _files.has(what)


func _missing(what: String) -> void:
	if what != "" and not _when.has("missing " + what):
		_when["missing " + what] = 0
		push_warning("Sound: there is no res://audio/%s.wav" % what)


func play(what: String, from: Node = null, loud := 0.0, pitch := 1.0, bus := "Effects") -> void:
	if not _files.has(what):
		if what.ends_with("_heavy"):
			play(what.trim_suffix("_heavy"), from, loud + 2.0, pitch * 0.85, bus)
		else:
			_missing(what)
		return
	if Engine.get_process_frames() - _when.get(what, -9) < 2:  # ten hits in one frame are one sound
		return
	_when[what] = Engine.get_process_frames()
	var list: Array = _files[what]
	var i := randi() % list.size()
	if list.size() > 1 and i == _last.get(what, -1):
		i = (i + 1) % list.size()
	_last[what] = i
	var p: Node
	if from is Node2D:
		p = AudioStreamPlayer2D.new()
		p.max_distance = 2400.0
		p.panning_strength = 0.6
	elif from is Node3D:
		p = AudioStreamPlayer3D.new()
	else:
		p = AudioStreamPlayer.new()
	p.stream = load(list[i])
	p.volume_db = loud + randf_range(-1.5, 0.5)
	p.pitch_scale = pitch * randf_range(0.94, 1.06)
	p.bus = bus
	p.name = what
	(get_tree().current_scene if get_tree().current_scene and p is not AudioStreamPlayer else self).add_child(p)
	if p is not AudioStreamPlayer:
		p.global_position = from.global_position
	p.play()
	p.finished.connect(p.queue_free)


func place(a := "", b := "", seconds := 1.5) -> void:
	for old in _beds:
		_fade(old, -60.0, seconds, true)
	_beds.clear()
	for what in [a, b]:
		if what != "" and _files.has(what):
			_beds.append(_start_loop(_files[what][0], "Place", seconds, 0.0, what))
		else:
			_missing(what)


func music(what := "", seconds := 2.0) -> void:
	if what == _song_name:
		return
	_song_name = what
	if _song:
		_fade(_song, -60.0, seconds, true)
		_song = null
	if _files.has("music_" + what):
		_song = _start_loop(_files["music_" + what][0], "Music", seconds, -4.0, "music_" + what)
	elif what != "":
		_missing("music_" + what)


func duck(seconds := 2.0, by := -9.0) -> void:
	_ducking = maxf(_ducking, seconds)
	for b in ["Music", "Place"]:
		_bus_to(b, by, 0.15)


func hush(seconds := 2.0) -> void:
	duck(seconds, -50.0)


func _process(delta: float) -> void:
	if _ducking > 0.0:
		_ducking -= minf(delta / maxf(Engine.time_scale, 0.001), 0.05)
		if _ducking <= 0.0:
			for b in ["Music", "Place"]:
				_bus_to(b, 0.0, 1.2)


# ducking uses its own amplify effect, so the volume the player chose stays as it is
func _bus_to(bus: String, db: float, seconds: float) -> void:
	var i := AudioServer.get_bus_index(bus)
	if AudioServer.get_bus_effect_count(i) == 0:
		AudioServer.add_bus_effect(i, AudioEffectAmplify.new())
	create_tween().set_ignore_time_scale(true).tween_property(AudioServer.get_bus_effect(i, 0), "volume_db", db, seconds)


func _start_loop(file: String, bus: String, seconds: float, db: float, what: String) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	var s: AudioStream = load(file).duplicate()
	if s is AudioStreamWAV:
		s.loop_mode = AudioStreamWAV.LOOP_FORWARD
		s.loop_end = int(s.get_length() * s.mix_rate)
	else:
		s.loop = true
	p.stream = s
	p.bus = bus
	p.volume_db = -40.0
	p.name = what
	add_child(p)
	p.play()
	_fade(p, db, seconds, false)
	return p


func _fade(p: AudioStreamPlayer, db: float, seconds: float, then_free: bool) -> void:
	var tw := create_tween().set_ignore_time_scale(true)
	tw.tween_property(p, "volume_db", db, seconds)
	if then_free:
		tw.tween_callback(p.queue_free)

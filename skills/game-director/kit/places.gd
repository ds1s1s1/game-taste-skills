extends Node2D
# Six places to start from. add_kit.py --new "Name" --place crypt puts one of them into main.gd as build_place().
# Every one is as large as the screen shows, so that every picture has the whole place in it. A larger world is more places, not a larger floor.
# Things stand in groups, along the walls and around what people do there, and the middle stays free to walk.

var hero := CharacterBody2D.new()


func place_shop() -> Node2D:
	Stage.dark(self, Color("6d6a90"))
	var room := Stage.room(self, Rect2(0, 0, 880, 400), {"floor": "boards", "wall": "panel", "colors": [Color("8a5d42"), Color("a8734f"), Color("5f8076")]})
	Stage.thing(room, "shelf", Vector2(80, 26), {"second": Color("c96f4a")})
	Stage.thing(room, "lamp", Vector2(172, 44))
	Stage.thing(room, "window", Vector2(280, 0), {"light": Color("7fa8ff"), "reach": 240.0})
	Stage.thing(room, "counter", Vector2(470, 70), {"wide": 210.0, "color": Color("8a5a3a"), "second": Color("d6a86c")})
	Stage.thing(room, "kettle", Vector2(415, 71), {"lift": 76.0})
	Stage.thing(room, "cup", Vector2(520, 71), {"lift": 76.0})
	Stage.thing(room, "door", Vector2(660, 0), {"color": Color("a8563f")})
	Stage.thing(room, "stove", Vector2(790, 46), {"reach": 200.0})
	Stage.thing(room, "rug", Vector2(620, 300), {"wide": 300.0, "color": Color("3f6f73")})
	Stage.thing(room, "table", Vector2(620, 270), {"color": Color("9a6a45")})
	Stage.thing(room, "candle", Vector2(600, 271), {"lift": 62.0})
	Stage.thing(room, "cup", Vector2(650, 271), {"lift": 62.0})
	Stage.thing(room, "stool", Vector2(525, 285))
	Stage.thing(room, "stool", Vector2(745, 328))  # pushed back: somebody left in a hurry
	Stage.thing(room, "plant", Vector2(50, 370))
	Stage.thing(room, "crate", Vector2(130, 384))
	Stage.air(self, Rect2(0, 0, 880, 400), "dust")
	hero.add_child(Figure.make({"build": "slim", "head": "bun", "hold": "tray", "main": Color("b5524a"), "second": Color("f0e2c0")}))
	Look.grade(Color("1d1a33"), Color("ffe2b8"), 0.35)
	return room


func place_crypt() -> Node2D:
	Stage.ink = Color("0b0f14")
	Stage.dark(self, Color("66789a"))
	var room := Stage.room(self, Rect2(0, 0, 880, 400), {"floor": "stone", "wall": "brick", "colors": [Color("4f6377"), Color("6b7f93"), Color("56656f")], "wear": 0.9})
	Stage.thing(room, "statue", Vector2(440, 34), {"size": 1.2})
	Stage.thing(room, "candle", Vector2(385, 46), {"light": Color("7dffc8"), "reach": 220.0})
	Stage.thing(room, "candle", Vector2(495, 46), {"light": Color("7dffc8"), "reach": 220.0})
	Stage.thing(room, "banner", Vector2(270, 0))
	Stage.thing(room, "banner", Vector2(610, 0))
	Stage.thing(room, "door", Vector2(790, 0), {"color": Color("4a4038")})
	Stage.thing(room, "pillar", Vector2(120, 110))
	Stage.thing(room, "pillar", Vector2(690, 110))
	Stage.thing(room, "pillar", Vector2(120, 370))
	Stage.thing(room, "pillar", Vector2(760, 370))
	Stage.thing(room, "grave", Vector2(40, 60))
	Stage.thing(room, "grave", Vector2(200, 50))
	Stage.thing(room, "bones", Vector2(215, 350))
	Stage.thing(room, "bones", Vector2(640, 90))
	Stage.thing(room, "puddle", Vector2(560, 340), {"color": Color(0.3, 0.8, 0.7, 0.35)})
	Stage.thing(room, "rock", Vector2(840, 330))
	Stage.air(self, Rect2(0, 0, 880, 400), "embers", {"color": Color("7dffc8")})
	hero.add_child(Figure.make({"build": "coat", "head": "hood", "hold": "blade", "main": Color("e8ddc8"), "second": Color("e2553d")}))
	Look.grade(Color("0e2030"), Color("d8ffe8"), 0.4)
	return room


func place_pool() -> Node2D:
	Stage.ink = Color("06131a")
	Stage.dark(self, Color("5f7f95"))
	var room := Stage.room(self, Rect2(0, 0, 880, 400), {"floor": "tiles", "wall": "tiles", "colors": [Color("5c8798"), Color("7aa6b4"), Color("6a96a6")], "wear": 0.8})
	Stage.ground(self, Rect2(300, 130, 520, 220), "tiles", Color("d8e8e8"), Color("eefafa"), {"z": -8})
	Stage.ground(self, Rect2(314, 144, 492, 192), "water", Color("0d4a5e"), Color("2fb2c0"), {"z": -7})
	for i in 4:
		Stage.thing(room, "locker", Vector2(40 + i * 48, 26), {"color": Color("a8563f") if i == 2 else Color("6d93a4")})  # one is not like the others
	Stage.thing(room, "bench", Vector2(120, 110), {"color": Color("c98d55")})
	Stage.thing(room, "window", Vector2(400, 0), {"light": Color("9fd0ff"), "reach": 280.0})
	Stage.thing(room, "window", Vector2(520, 0))
	Stage.thing(room, "sign", Vector2(640, 40))
	Stage.thing(room, "door", Vector2(770, 0), {"color": Color("3d5560")})
	Stage.thing(room, "puddle", Vector2(210, 200))
	Stage.thing(room, "puddle", Vector2(150, 330), {"size": 0.7})
	Stage.thing(room, "stool", Vector2(260, 90))
	Stage.thing(room, "book", Vector2(120, 111), {"lift": 34.0})
	Stage.thing(room, "crate", Vector2(40, 380), {"color": Color("7a8f98")})
	Stage.light(room, Vector2(560, 240), Color("4fe0e6"), 420.0, {"energy": 0.8})
	Stage.air(self, Rect2(0, 0, 880, 400), "motes")
	hero.add_child(Figure.make({"build": "coat", "head": "cap", "hold": "torch", "main": Color("d9a441"), "second": Color("33506b"), "mood": "afraid"}))
	Look.style("cold")
	Look.grade(Color("04202c"), Color("fff0d0"), 0.35)
	return room


func place_office() -> Node2D:
	Stage.ink = Color("0d0b12")
	Stage.dark(self, Color("6a6f86"))
	var room := Stage.room(self, Rect2(0, 0, 880, 400), {"floor": "carpet", "wall": "plaster", "colors": [Color("5d6b5e"), Color("74826f"), Color("9a8f7a")]})
	Stage.thing(room, "locker", Vector2(36, 26), {"color": Color("7d8577")})
	Stage.thing(room, "locker", Vector2(84, 26), {"color": Color("7d8577")})
	Stage.thing(room, "locker", Vector2(132, 26), {"color": Color("7d8577")})
	Stage.thing(room, "window", Vector2(300, 0), {"light": Color("9db8d8"), "reach": 260.0})
	Stage.thing(room, "window", Vector2(420, 0), {"light": Color("9db8d8"), "reach": 260.0})
	Stage.thing(room, "door", Vector2(570, 0), {"color": Color("6b4a35")})
	Stage.thing(room, "shelf", Vector2(710, 26), {"second": Color("a3483c")})
	Stage.thing(room, "plant", Vector2(830, 60))
	Stage.thing(room, "counter", Vector2(560, 230), {"wide": 230.0, "color": Color("7a4f35"), "second": Color("b98a5c")})
	Stage.thing(room, "papers", Vector2(500, 231), {"lift": 76.0})
	Stage.thing(room, "papers", Vector2(560, 231), {"lift": 76.0})
	Stage.thing(room, "candle", Vector2(640, 231), {"lift": 76.0, "light": Color("ffc874"), "reach": 260.0})
	Stage.thing(room, "stool", Vector2(560, 290))
	Stage.thing(room, "stool", Vector2(400, 250))  # the chair for the one who answers
	Stage.thing(room, "crate", Vector2(50, 340))
	Stage.thing(room, "crate", Vector2(112, 372))
	Stage.thing(room, "papers", Vector2(220, 330))
	Stage.air(self, Rect2(0, 0, 880, 400), "dust")
	hero.add_child(Figure.make({"build": "coat", "head": "hat", "main": Color("b08a5a"), "second": Color("e8dcc0")}))
	Look.grade(Color("141a24"), Color("ffe6b0"), 0.4)
	return room


func place_street() -> Node2D:
	Stage.ink = Color("2a2440")
	Stage.dark(self, Color("a9a4d8"))
	Stage.ground(self, Rect2(-60, -170, 1000, 640), "plaster", Color("aebbe0"), Color("eef2ff"), {"wear": 0.35})
	Stage.ground(self, Rect2(-60, 170, 1000, 110), "stone", Color("8088b4"), Color("a4abd2"), {"z": -9})
	var room := Node2D.new()
	room.y_sort_enabled = true
	room.add_to_group("stage_rooms")
	add_child(room)
	Stage.wall(room, Rect2(40, -60, 330, 60), "panel", Color("a8605c"), {"height": 130.0})
	Stage.wall(room, Rect2(520, -60, 330, 60), "plaster", Color("93a3cc"), {"height": 150.0})
	Stage.wall(room, Rect2(-60, 420, 1000, 20), "stone", Color("8088b4"), {"height": 14.0})  # the edges of the walk
	Stage.wall(room, Rect2(-60, -80, 1000, 20), "stone", Color("8088b4"), {"height": 14.0})
	Stage.wall(room, Rect2(-60, -60, 20, 480), "stone", Color("8088b4"), {"height": 14.0})
	Stage.wall(room, Rect2(920, -60, 20, 480), "stone", Color("8088b4"), {"height": 14.0})
	Stage.thing(room, "window", Vector2(110, 2), {"light": Color("ffc46b"), "reach": 220.0, "color": Color("ffd98a"), "second": Color("fff2c8")})
	Stage.thing(room, "door", Vector2(210, 2), {"color": Color("4d6f8a")})
	Stage.thing(room, "window", Vector2(310, 2), {"light": Color("ffc46b"), "reach": 220.0, "color": Color("ffd98a"), "second": Color("fff2c8")})
	Stage.thing(room, "door", Vector2(600, 2), {"color": Color("9a4a5a")})
	Stage.thing(room, "window", Vector2(740, 2))
	Stage.thing(room, "tree", Vector2(445, 60), {"color": Color("5b8f92")})
	Stage.thing(room, "tree", Vector2(30, 160), {"color": Color("6b9f9a"), "size": 1.2})
	Stage.thing(room, "tree", Vector2(880, 340), {"color": Color("5b8f92"), "size": 1.3})
	Stage.thing(room, "barrel", Vector2(395, 40))
	Stage.thing(room, "crate", Vector2(690, 40))
	Stage.thing(room, "sign", Vector2(500, 150))
	Stage.thing(room, "lamp", Vector2(330, 160), {"reach": 380.0})
	Stage.thing(room, "bench", Vector2(670, 160))
	Stage.thing(room, "fence", Vector2(140, 340), {"wide": 220.0})
	Stage.thing(room, "bush", Vector2(290, 345), {"color": Color("7fa8b0")})
	Stage.thing(room, "fence", Vector2(620, 340), {"wide": 220.0})
	Stage.air(self, Rect2(-60, -170, 1000, 640), "snow", {"much": 1.5})
	hero.add_child(Figure.make({"build": "child", "head": "cap", "hold": "lantern", "main": Color("e2613d"), "second": Color("ffd166")}))
	Look.style("storybook")
	Look.grade(Color("4a3f7a"), Color("fff4e0"), 0.25)
	return room


func place_forest() -> Node2D:
	Stage.ink = Color("0f1a17")
	Stage.dark(self, Color("7f97a0"))
	Stage.ground(self, Rect2(-60, -170, 1000, 640), "grass", Color("4d7a58"), Color("6f9a63"))
	Stage.ground(self, Rect2(-60, 150, 1000, 120), "earth", Color("8a6f52"), Color("a68a66"), {"z": -9})
	var room := Node2D.new()
	room.y_sort_enabled = true
	room.add_to_group("stage_rooms")
	add_child(room)
	for i in 8:  # two rows of trees close the place; walls would look like a box
		Stage.thing(room, "tree", Vector2(-20 + i * 130, -20 + (i % 3) * 22), {"size": 1.1 + (i % 2) * 0.25, "color": Color("4f8062") if i % 2 else Color("3f6f5c")})
	for i in 5:
		Stage.thing(room, "bush", Vector2(20 + i * 210, 430 - (i % 2) * 24), {"size": 1.3})
	Stage.thing(room, "statue", Vector2(640, 110), {"color": Color("93a08f")})
	Stage.thing(room, "candle", Vector2(590, 118), {"light": Color("ffd08a"), "reach": 220.0})
	Stage.thing(room, "candle", Vector2(690, 118), {"light": Color("ffd08a"), "reach": 220.0})
	Stage.thing(room, "rock", Vector2(120, 130))
	Stage.thing(room, "rock", Vector2(820, 320), {"size": 1.3})
	Stage.thing(room, "sign", Vector2(230, 140))
	Stage.thing(room, "grass", Vector2(330, 320))
	Stage.thing(room, "grass", Vector2(480, 120))
	Stage.thing(room, "grass", Vector2(700, 340))
	Stage.thing(room, "puddle", Vector2(480, 330))
	Stage.air(self, Rect2(-60, -170, 1000, 640), "leaves")
	hero.add_child(Figure.make({"build": "robe", "head": "hood", "hold": "staff", "main": Color("c65b3f"), "second": Color("f0d9a0")}))
	Look.grade(Color("10302e"), Color("ffe9b0"), 0.35)
	return room

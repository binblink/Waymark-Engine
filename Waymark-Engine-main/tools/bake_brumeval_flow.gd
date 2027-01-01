extends SceneTree

# Run with --headless --script res://tools/bake_brumeval_flow.gd after changing the map.
# Data texture only. Coordinates relative to the river crop, x, y, half-width.
const ORIGIN := Vector2i(1180, 230)
const BED := [
	[[414,23,5],[386,33,8],[372,48,9],[374,75,11],[398,90,13],[420,109,13],
	[404,124,11],[370,139,15],[352,160,14],[335,186,10],[308,201,15]],
	[[268,210,14],[234,222,16],[149,254,21],[151,286,23],[150,309,16]],
	# The arch occludes the stream. Start again below the stonework.
	[[141,352,7],[141,367,16],[168,384,13],[242,404,17],[302,426,18],
	[350,457,24],[346,486,25],[326,501,23],[233,544,24],[208,566,19],
	[118,593,24],[62,607,23],[39,620,19],[41,647,17],[100,672,18]],
	# Mill tailrace
	[[335,388,14],[329,412,16],[310,431,15]]
]
const FALLS := [Rect2i(362,53,24,28),Rect2i(347,139,34,19),
	Rect2i(306,385,47,33),Rect2i(193,543,56,22),Rect2i(21,620,39,23)]

func _initialize() -> void:
	var source := Image.load_from_file("res://assets/karn/livre/brumeval.png")
	var field := Image.create_empty(460,695,false,Image.FORMAT_RGB8)
	field.fill(Color(0.5,0.5,0))
	for y in field.get_height():
		for x in field.get_width():
			var pixel := Vector2i(x,y)
			var sample := source.get_pixelv(ORIGIN + pixel)
			# Cool washes only. Keep the warm pen strokes, banks, boulders and foliage.
			var wet := smoothstep(0.018,0.085,sample.b - sample.r)
			if wet <= 0.0:
				continue
			var weight := 0.0
			var flow := Vector2.ZERO
			for path in BED:
				for i in range(1,path.size()):
					var a: Array = path[i-1]
					var b: Array = path[i]
					var v := Vector2(a[0],a[1])
					var d := Vector2(b[0],b[1]) - v
					var p := Vector2(pixel) - v
					var t := clampf(p.dot(d)/d.length_squared(),0,1)
					var r := (p-t*d).length()/lerpf(a[2],b[2],t)
					var w := 1.0-smoothstep(0.56,1.08,r)
					flow += d.normalized()*w
					weight = maxf(weight,w)
			if weight == 0:
				continue
			flow = flow.normalized()*0.22
			for fall in FALLS:
				if fall.has_point(pixel):
					flow = Vector2(-0.12,0.46)
			field.set_pixelv(pixel,Color(0.5+flow.x,0.5+flow.y,weight*wet))
	quit(field.save_png("res://assets/karn/livre/brumeval_flow.png"))

extends NavigationRegion2D

# Called when the node enters the scene tree for the first time.
func _ready():
	navigation_polygon.source_geometry_mode = NavigationPolygon.SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN
	navigation_polygon.source_geometry_group_name = "tilemap"
	navigation_polygon.clear()
	navigation_polygon.add_outline(
		PackedVector2Array(
			[
				Vector2(0, 0),
				Vector2(1920, 0),
				Vector2(1920, 1080),
				Vector2(0, 1080)
			]
		)
	)
	navigation_polygon.agent_radius = 20
	bake_navigation_polygon()

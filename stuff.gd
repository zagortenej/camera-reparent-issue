extends Node3D

var _silly_node_path = "../Things/ConcreteCube"
var _camera_node_path = "../Camera3D"
var _gizmo_node_path = "../Gizmo"

func _ready() -> void:
	var _camera = get_node(_camera_node_path)
	var _gizmo = get_node(_gizmo_node_path)
	print('_camera %s' % _camera)

	print('gizmo %s' % str(_gizmo) );

	print('camera %s' % str(_camera) );
	print('before %s' % str(_camera.get_parent_node_3d()) );
	# this line produces error messages in Debugger
	_camera.reparent( _gizmo, false );
	# this line works ok
	#_camera.reparent.call_deferred( _gizmo, false );
	print('after %s' % str(_camera.get_parent_node_3d()) );

	var silly_node = get_node( _silly_node_path );
	print('silly_node %s' % str(silly_node) );
	print('before %s' % str(silly_node.get_parent_node_3d()) );
	silly_node.reparent( _gizmo, false );
	print('after %s' % str(silly_node.get_parent_node_3d()) );

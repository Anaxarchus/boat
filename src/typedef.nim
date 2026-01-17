import raylib

type
    Vector2* = raylib.Vector2
    Vector3* = raylib.Vector3
    Vector4* = raylib.Vector4
    Color* = raylib.Color
    Rect2* = raylib.Rectangle
    AABB* = object
        position*: Vector2
        size*: Vector2
    Matrix* = raylib.Matrix
    Basis* = object
        x*, y*, z*: Vector3
    Transform2D* = object
        origin*: Vector2
        x*, y*: Vector2
    Transform3D* = object
        origin*: Vector3
        basis*: Basis
    Quaternion* = distinct Vector4
    Plane* = object
        normal*: Vector3
        d*, x*, y*, z*: float32

proc `+`*(a,b: Vector2): Vector2 =
    return Vector2(x: a.x + b.x, y: a.y + b.y)
proc `-`*(a,b: Vector2): Vector2 =
    return Vector2(x: a.x - b.x, y: a.y - b.y)
proc `*`*(a,b: Vector2): Vector2 =
    return Vector2(x: a.x * b.x, y: a.y * b.y)
proc `*`*(a: Vector2, b: float32): Vector2 =
    return Vector2(x: a.x * b, y: a.y * b)
proc `/`*(a,b: Vector2): Vector2 =
    return Vector2(x: a.x / b.x, y: a.y / b.y)
proc `/`*(a: Vector2, b: float32): Vector2 =
    return Vector2(x: a.x / b, y: a.y / b)

proc `+`*(a,b: Vector3): Vector3 =
    return Vector3(x: a.x + b.x, y: a.y + b.y, z: a.z + b.z)
proc `-`*(a,b: Vector3): Vector3 =
    return Vector3(x: a.x - b.x, y: a.y - b.y, z: a.z - b.z)
proc `*`*(a,b: Vector3): Vector3 =
    return Vector3(x: a.x * b.x, y: a.y * b.y, z: a.z * b.z)
proc `*`*(a: Vector3, b: float32): Vector3 =
    return Vector3(x: a.x * b, y: a.y * b, z: a.z * b)
proc `/`*(a,b: Vector3): Vector3 =
    return Vector3(x: a.x / b.x, y: a.y / b.y, z: a.z / b.z)
proc `/`*(a: Vector3, b: float32): Vector3 =
    return Vector3(x: a.x / b, y: a.y / b, z: a.z / b)

proc `+`*(a,b: Vector4): Vector4 =
    return Vector4(x: a.x + b.x, y: a.y + b.y, z: a.z + b.z, w: a.w + b.w)
proc `-`*(a,b: Vector4): Vector4 =
    return Vector4(x: a.x - b.x, y: a.y - b.y, z: a.z - b.z, w: a.w - b.w)
proc `*`*(a,b: Vector4): Vector4 =
    return Vector4(x: a.x * b.x, y: a.y * b.y, z: a.z * b.z, w: a.w * b.w)
proc `*`*(a: Vector4, b: float32): Vector4 =
    return Vector4(x: a.x * b, y: a.y * b, z: a.z * b, w: a.w * b)
proc `/`*(a,b: Vector4): Vector4 =
    return Vector4(x: a.x / b.x, y: a.y / b.y, z: a.z / b.z, w: a.w / b.w)
proc `/`*(a: Vector4, b: float32): Vector4 =
    return Vector4(x: a.x / b, y: a.y / b, z: a.z / b, w: a.w / b)
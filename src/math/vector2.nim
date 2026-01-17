import ../typedef, mathdefs, std/math

proc vector2*(x, y: float32): Vector2 =
  Vector2(x: x, y: y)

proc dot*(a, b: Vector2): float32 =
  a.x*b.x + a.y*b.y

proc cross*(a, b: Vector2): float32 =
  # 2D cross product (scalar)
  a.x*b.y - a.y*b.x

proc distance_squared_to*(a, b: Vector2): float32 =
  let dx = b.x - a.x
  let dy = b.y - a.y
  dx*dx + dy*dy

proc distance_to*(a, b: Vector2): float32 =
  sqrt(distance_squared_to(a, b))

proc length_squared*(v: Vector2): float32 =
  v.x*v.x + v.y*v.y

proc length*(v: Vector2): float32 =
  sqrt(length_squared(v))

proc angle*(v: Vector2): float32 =
  arctan2(v.y, v.x)

proc angle_to*(a, b: Vector2): float32 =
  arctan2(cross(a, b), dot(a, b))

proc angle_to_point*(a, b: Vector2): float32 =
  angle(Vector2(x: b.x - a.x, y: b.y - a.y))

proc is_zero_approx*(v: Vector2): bool =
  abs(v.x) < CMP_EPSILON and abs(v.y) < CMP_EPSILON

proc is_equal_approx*(a, b: Vector2): bool {.inline.} =
  distance_squared_to(a, b) < CMP_EPSILON*CMP_EPSILON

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
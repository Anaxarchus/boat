import std/math

type
  Vector2* = object
    x*, y*: float32

const
  VectorUp* = Vector2(x: 0.0, y: 1.0)
  VectorDown* = Vector2(x: 0.0, y: -1.0)
  VectorLeft* = Vector2(x: -1.0, y: 0.0)
  VectorRight* = Vector2(x: 1.0, y: 0.0)
  VectorZero* = Vector2(x: 0.0, y: 0.0)
  VectorOne* = Vector2(x: 1.0, y: 1.0)
  VectorInf* = Vector2(x: high(float32), y: high(float32))


# --- Helpers --- #
func fposmod(x, y: float32): float32 {.inline.} =
  let r = x mod y
  if r < 0: r + abs(y) else: r

func snapped(value: float32, step: float32): float32 {.inline.} =
    if step != 0.0:
        return math.floor(value / step + 0.5) * step
    return value


# --- Operators --- #
func `+`*(a,b: Vector2): Vector2 {.inline.} =
    return Vector2(x: a.x + b.x, y: a.y + b.y)
func `+=`*(a: var Vector2, b: Vector2) {.inline.} =
    a.x += b.x
    a.y += b.y

func `-`*(v: Vector2): Vector2 {.inline.} =
  Vector2(x: -v.x, y: -v.y)
func `-`*(a,b: Vector2): Vector2 {.inline.} =
    return Vector2(x: a.x - b.x, y: a.y - b.y)
func `-=`*(a: var Vector2, b: Vector2) {.inline.} =
    a.x -= b.x
    a.y -= b.y

func `*`*(a,b: Vector2): Vector2 {.inline.} =
    return Vector2(x: a.x * b.x, y: a.y * b.y)
func `*=`*(a: var Vector2, b: Vector2) {.inline.} =
    a.x *= b.x
    a.y *= b.y

func `*`*(a: Vector2, b: float32): Vector2 {.inline.} =
    return Vector2(x: a.x * b, y: a.y * b)
func `*=`*(a: var Vector2, b: float32) {.inline.} =
    a.x *= b
    a.y *= b

func `/`*(a,b: Vector2): Vector2 {.inline.} =
    return Vector2(x: a.x / b.x, y: a.y / b.y)
func `/=`*(a: var Vector2, b: Vector2) {.inline.} =
    a.x /= b.x
    a.y /= b.y

func `/`*(a: Vector2, b: float32): Vector2 {.inline.} =
    return Vector2(x: a.x / b, y: a.y / b)
func `/=`*(a: var Vector2, b: float32) {.inline.} =
    a.x /= b
    a.y /= b


# --- Methods --- #
func dot*(a,b: Vector2): float32 {.inline.} =
  return a.x * b.x + a.y * b.y

func cross*(a,b: Vector2): float32 {.inline.} =
  return a.x * b.y - a.y * b.x

func angle*(v: Vector2): float32 {.inline.} =
  return arctan2(v.y, v.x)

func fromAngle*(p_angle: float32): Vector2 {.inline.} =
  return Vector2(x: cos(p_angle), y: sin(p_angle))

func lengthSquared*(v: Vector2): float32 {.inline.} =
  return v.x * v.x + v.y * v.y

func length*(v: Vector2): float32 {.inline.} =
  return sqrt(lengthSquared(v))

func normalize*(v: var Vector2) {.inline.} =
  var l = v.x * v.x + v.y * v.y
  if l != 0:
    l = sqrt(l)
    v.x /= l
    v.y /= l

func normalized*(v: Vector2): Vector2 {.inline.} =
  result = v
  result.normalize()

func isNormalized*(v: Vector2): bool {.inline.} =
  return almostEqual(v.lengthSquared(), 1)

func distanceSquaredTo*(a, b: Vector2): float32 {.inline.} =
  return (a.x - b.x) * (a.x - b.x) + (a.y - b.y) * (a.y - b.y)

func distanceTo*(a, b: Vector2): float32 {.inline.} =
  return sqrt(distanceSquaredTo(a, b))

func angleTo*(a,b: Vector2): float32 {.inline.} =
  return arctan2(cross(a, b), dot(b, a))

func angleToPoint*(a,b: Vector2): float32 =
  return (b - a).angle()

func fsgn(x: float32): float32 {.inline.} =
  (x > 0.0).float32 - (x < 0.0).float32

func sign*(v: Vector2): Vector2 {.inline.} =
  return Vector2(x: fsgn(v.x), y: fsgn(v.y))

func floor*(v: Vector2): Vector2 {.inline.} =
  return Vector2(x: floor(v.x), y: floor(v.y))

func ceil*(v: Vector2): Vector2 {.inline.} =
  return Vector2(x: ceil(v.x), y: ceil(v.y))

func round*(v: Vector2): Vector2 {.inline.} =
  return Vector2(x: round(v.x), y: round(v.y))

func rotated*(v: Vector2, by: float32): Vector2 {.inline.} =
  let sine = sin(by)
  let cosi = cos(by)
  return Vector2(
    x: v.x * cosi - v.y * sine,
    y: v.x * sine + v.y * cosi)

func posmod*(v: Vector2, pmod: float32): Vector2 {.inline.} =
  return Vector2(x: fposmod(v.x, pmod), y: fposmod(v.y, pmod))

func posmod*(a,b: Vector2): Vector2 {.inline.} =
  return Vector2(x: fposmod(a.x, b.x), y: fposmod(a.y, b.y))

func project*(a,b: Vector2): Vector2 {.inline.} =
  return b * (a.dot(b) / b.lengthSquared())

func clamp*(v, min, max: Vector2): Vector2 {.inline.} =
  return Vector2(
    x: math.clamp(v.x, min.x .. max.x),
    y: math.clamp(v.y, min.y .. max.y))

func clamp*(v: Vector2, min, max: float32): Vector2 {.inline.} =
  return Vector2(
    x: math.clamp(v.x, min .. max),
    y: math.clamp(v.y, min .. max))

func snapped*(v, step: Vector2): Vector2 {.inline.} =
  return Vector2(
    x: snapped(v.x, step.x),
    y: snapped(v.y, step.y))

func snapped*(v: Vector2, step: float32): Vector2 {.inline.} =
  return Vector2(
    x: snapped(v.x, step),
    y: snapped(v.y, step))

func limitLength*(v: Vector2, length: float32): Vector2 {.inline.} =
  let l = v.length()
  var vec = v
  if l > 0.0 and length < l:
    vec /= l
    vec *= length
  return vec

func moveToward*(a, b: Vector2, delta: float32): Vector2 {.inline.} =
  let v = a
  let vd = b - v
  let len = vd.length()
  return if len <= delta or len < 1e-6: b else: v + vd / len * delta

func slide*(self, normal: Vector2): Vector2 {.inline.} =
  assert abs(normal.lengthSquared() - 1.0) < 1e-6, "Normal must be normalized"
  self - normal * self.dot(normal)

func reflect*(self, normal: Vector2): Vector2 {.inline.} =
  assert abs(normal.lengthSquared() - 1.0) < 1e-6, "Normal must be normalized"
  normal * 2.0 * self.dot(normal) - self

func bounce*(self, normal: Vector2): Vector2 {.inline.} =
  -self.reflect(normal)

func isEqualApprox*(self, other: Vector2): bool {.inline.} =
  almostEqual(self.x, other.x) and almostEqual(self.y, other.y)

func isZeroApprox*(self: Vector2): bool {.inline.} =
  almostEqual(self.x, 0.0) and almostEqual(self.y, 0.0)

type Rect2* = object
  position*, size*: Vector2

const
  RectZero* = Rect2(position: VectorZero, size: VectorZero)
  RectOne* = Rect2(position: VectorZero, size: VectorOne)

func center*(self: Rect2): Vector2 {.inline.} =
  return self.position + self.size * 0.5

func topRight*(self: Rect2): Vector2 {.inline.} =
  return self.position + Vector2(x: self.size.x, y: 0.0)

func topLeft*(self: Rect2): Vector2 {.inline.} =
  return self.position

func bottomRight*(self: Rect2): Vector2 {.inline.} =
  return self.position + self.size

func bottomLeft*(self: Rect2): Vector2 {.inline.} =
  return self.position + Vector2(x: 0.0, y: self.size.y)

func distanceSquaredTo*(self: Rect2, point: Vector2): float32 {.inline.} =
  var dx = 0.0f
  if point.x < self.position.x:
    dx = self.position.x - point.x
  elif point.x > self.position.x + self.size.x:
    dx = point.x - (self.position.x + self.size.x)

  var dy = 0.0f
  if point.y < self.position.y:
    dy = self.position.y - point.y
  elif point.y > self.position.y + self.size.y:
    dy = point.y - (self.position.y + self.size.y)

  return dx*dx + dy*dy

func distanceTo*(self: Rect2, point: Vector2): float32 {.inline.} =
  return sqrt(distanceSquaredTo(self, point))

func intersects*(self: Rect2, other: Rect2; includeBorders: bool = false): bool {.inline.} =
  # Debug check for negative sizes
  assert self.size.x >= 0.0 and self.size.y >= 0.0 and
         other.size.x >= 0.0 and other.size.y >= 0.0,
    "Rect2 size is negative, use Rect2.abs() to get positive sizes"

  if includeBorders:
    if self.position.x > other.position.x + other.size.x:
      return false
    if self.position.x + self.size.x < other.position.x:
      return false
    if self.position.y > other.position.y + other.size.y:
      return false
    if self.position.y + self.size.y < other.position.y:
      return false
  else:
    if self.position.x >= other.position.x + other.size.x:
      return false
    if self.position.x + self.size.x <= other.position.x:
      return false
    if self.position.y >= other.position.y + other.size.y:
      return false
    if self.position.y + self.size.y <= other.position.y:
      return false

  return true

func hasPoint*(self: Rect2, point: Vector2): bool {.inline.} =
  assert self.size.x >= 0.0 and self.size.y >= 0.0,
    "Rect2 size is negative, use Rect2.abs() to get a positive size"

  if point.x < self.position.x:
    return false
  if point.y < self.position.y:
    return false
  if point.x >= self.position.x + self.size.x:
    return false
  if point.y >= self.position.y + self.size.y:
    return false

  return true

func intersection*(self: Rect2, other: Rect2): Rect2 {.inline.} =
  var newRect = other

  if not self.intersects(other):
    return Rect2(position: Vector2(x: 0, y: 0), size: Vector2(x: 0, y: 0)) # empty rect

  # Compute intersection position
  newRect.position = Vector2(
    x: max(other.position.x, self.position.x),
    y: max(other.position.y, self.position.y)
  )

  # Compute intersection end points
  let otherEnd = other.position + other.size
  let selfEnd = self.position + self.size

  # Compute size as min(end points) - position
  newRect.size = Vector2(
    x: min(otherEnd.x, selfEnd.x) - newRect.position.x,
    y: min(otherEnd.y, selfEnd.y) - newRect.position.y
  )
  return newRect

func merge*(self: Rect2, other: Rect2): Rect2 {.inline.} =
  # Debug check for negative sizes
  assert self.size.x >= 0.0 and self.size.y >= 0.0 and
         other.size.x >= 0.0 and other.size.y >= 0.0,
    "Rect2 size is negative, use Rect2.abs() to get positive sizes"

  var newRect: Rect2

  # Minimum position
  newRect.position = Vector2(
    x: min(self.position.x, other.position.x),
    y: min(self.position.y, other.position.y)
  )

  # Maximum end point
  let selfEnd = self.position + self.size
  let otherEnd = other.position + other.size
  let maxEnd = Vector2(
    x: max(selfEnd.x, otherEnd.x),
    y: max(selfEnd.y, otherEnd.y)
  )

  # Compute size relative to position
  newRect.size = maxEnd - newRect.position

  return newRect

func encloses*(a, b: Rect2): bool {.inline.} =
  ## Returns true if `a` fully encloses `b`.
  # Debug check for negative sizes
  assert a.size.x >= 0.0 and a.size.y >= 0.0 and
         b.size.x >= 0.0 and b.size.y >= 0.0,
    "Rect2 size is negative, use Rect2.abs() to get positive sizes"

  return (b.position.x >= a.position.x) and
         (b.position.y >= a.position.y) and
         (b.position.x + b.size.x <= a.position.x + a.size.x) and
         (b.position.y + b.size.y <= a.position.y + a.size.y)


func hasArea*(self: Rect2): bool {.inline.} =
  return self.size.x > 0.0 and self.size.y > 0.0

func expandTo*(self: var Rect2, vec: Vector2) {.inline.} =
  # Debug check for negative size
  assert self.size.x >= 0.0 and self.size.y >= 0.0,
    "Rect2 size is negative, use Rect2.abs() to get a positive size"

  var begin = self.position
  var ending = self.position + self.size

  if vec.x < begin.x:
    begin.x = vec.x
  if vec.y < begin.y:
    begin.y = vec.y

  if vec.x > ending.x:
    ending.x = vec.x
  if vec.y > ending.y:
    ending.y = vec.y

  self.position = begin
  self.size = ending - begin

func growBy*(r: var Rect2, amount: float32) {.inline.} =
  r.position.x -= amount
  r.position.y -= amount
  r.size.x += amount * 2
  r.size.y += amount * 2

func growBy*(r: var Rect2, amount: Vector2) {.inline.} =
  r.position -= amount
  r.size += amount * 2

func grow*(r: Rect2, amount: float32): Rect2 {.inline.} =
  let v = Vector2(x: amount, y: amount)
  return Rect2(
    position: r.position - v,
    size: r.size + v * 2
  )

func grow*(r: Rect2, amount: Vector2): Rect2 {.inline.} =
  return Rect2(
    position: r.position - amount,
    size: r.size + amount * 2
  )


# --- Transform --- #

type Transform2D* = object
  origin*, scale*: Vector2
  rotation*: float32

const TransformIdentity* = Transform2D(origin: VectorZero, scale: VectorOne, rotation: 0f)

func localize*(t: Transform2D, v: Vector2): Vector2 {.inline.} =
  ## Transforms vector v **into the transform’s coordinate space**.
  ## This is "localizing" the point relative to t.
  let cosR = cos(-t.rotation)
  let sinR = sin(-t.rotation)
  let translated = Vector2(x: v.x - t.origin.x, y: v.y - t.origin.y)
  Vector2(
    x: (translated.x * cosR - translated.y * sinR) / t.scale.x,
    y: (translated.x * sinR + translated.y * cosR) / t.scale.y
  )

func globalize*(t: Transform2D, v: Vector2): Vector2 {.inline.} =
  ## Transforms vector v **out of the transform’s coordinate space**.
  ## Converts a local-space point into world space.
  let cosR = cos(t.rotation)
  let sinR = sin(t.rotation)
  let scaled = Vector2(x: v.x * t.scale.x, y: v.y * t.scale.y)
  Vector2(
    x: scaled.x * cosR - scaled.y * sinR + t.origin.x,
    y: scaled.x * sinR + scaled.y * cosR + t.origin.y
  )

func makeRelative*(parent, child: Transform2D): Transform2D {.inline.} =
  ## Returns child relative to parent (composition in parent space)
  let cosP = cos(parent.rotation)
  let sinP = sin(parent.rotation)
  let scaledOrigin = Vector2(x: child.origin.x * parent.scale.x, y: child.origin.y * parent.scale.y)
  let rotatedOrigin = Vector2(
    x: scaledOrigin.x * cosP - scaledOrigin.y * sinP,
    y: scaledOrigin.x * sinP + scaledOrigin.y * cosP
  )
  Transform2D(
    origin: parent.origin + rotatedOrigin,
    scale: Vector2(x: parent.scale.x * child.scale.x, y: parent.scale.y * child.scale.y),
    rotation: parent.rotation + child.rotation
  )

func makeAbsolute*(parent, child: Transform2D): Transform2D {.inline.} =
  ## Returns child in absolute/world space relative to parent
  let invChild = Transform2D(
    origin: -child.origin,
    scale: Vector2(x: 1 / child.scale.x, y: 1 / child.scale.y),
    rotation: -child.rotation
  )
  makeRelative(invChild, parent)

# Vector × Transform
func `*`*(v: Vector2, t: Transform2D): Vector2 {.inline.} =
  ## Returns `v` transformed into `t`s frame of reference.
  localize(t, v)

func `/`*(v: Vector2, t: Transform2D): Vector2 {.inline.} =
  ## Returns `v` transformed away from `t`s frame of reference.
  globalize(t, v)

# Transform × Transform
func `+`*(a, b: Transform2D): Transform2D {.inline.} =
  ## Returns `b` transformed into `a`s frame of reference.
  makeRelative(a, b)

func `-`*(a, b: Transform2D): Transform2D {.inline.} =
  ## Returns `b` transformed out of `a`s frame of reference.
  makeAbsolute(a, b)

func `*=`*(v: var Vector2, t: Transform2D) {.inline.} =
  ## Returns `v` transformed into `t`s frame of reference.
  v = v * t

func `/=`*(v: var Vector2, t: Transform2D) {.inline.} =
  ## Returns `v` transformed away from `t`s frame of reference.
  v = v / t

func `+=`*(a: var Transform2D, b: Transform2D) {.inline.} =
  ## Returns `b` transformed into `a`s frame of reference.
  a = a + b

func `-=`*(a: var Transform2D, b: Transform2D) {.inline.} =
  ## Returns `b` transformed out of `a`s frame of reference.
  a = a - b
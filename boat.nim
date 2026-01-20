import src/gmath, math

proc main() =
    echo "math loaded"
    var t = TransformIdentity
    t.origin = Vector2(x: 5.0, y: 5.0)
    var t2 = TransformIdentity
    t2.origin = Vector2(x: 6.0, y: 6.0)
    let t3 = t2 - t
    echo t3

    let local = Vector2(x: 0, y: 0)

    let world = local * t
    echo world

    let back = world / t
    echo back.round()

main()
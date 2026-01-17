concept Vector2Like = object
    x: float32
    y: float32

real_t distance_to(const Vector2 &p_vector2) const;
real_t distance_squared_to(const Vector2 &p_vector2) const;
real_t angle() const;
real_t angle_to(const Vector2 &p_vector2) const;
real_t angle_to_point(const Vector2 &p_vector2) const;
real_t dot(const Vector2 &p_other) const;
real_t cross(const Vector2 &p_other) const;
bool is_zero_approx() const;
bool is_equal_approx(const Vector2 &p_v) const;
import std/math, mathdefs

#************************************************************************#
#  math.nim                                                              #
#************************************************************************#
#                         This file is part of:                          #
#                             GODOT ENGINE                               #
#                        https://godotengine.org                         #
#************************************************************************#
# Copyright (c) 2014-present Godot Engine contributors (see AUTHORS.md). #
# Copyright (c) 2007-2014 Juan Linietsky, Ariel Manzur.                  #
#                                                                        #
# Permission is hereby granted, free of charge, to any person obtaining  #
# a copy of this software and associated documentation files (the        #
# "Software"), to deal in the Software without restriction, including    #
# without limitation the rights to use, copy, modify, merge, publish,    #
# distribute, sublicense, and/or sell copies of the Software, and to     #
# permit persons to whom the Software is furnished to do so, subject to  #
# the following conditions:                                              #
#                                                                        #
# The above copyright notice and this permission notice shall be         #
# included in all copies or substantial portions of the Software.        #
#                                                                        #
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,        #
# EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF     #
# MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. #
# IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY   #
# CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,   #
# TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE      #
# SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.                 #
#************************************************************************#

proc ease*(x: float32, c: float32): float32 =
    var p_x: float32 = x
    var p_c: float32 = c
    if (p_x < 0):
        p_x = 0
    elif (p_x > 1.0):
        p_x = 1.0
    if (p_c > 0):
        if (p_c < 1.0):
            return 1.0 - math.pow(1.0 - p_x, 1.0 / p_c)
        else:
            return math.pow(p_x, p_c)
    elif (p_c < 0):
        #inout ease

        if (p_x < 0.5):
            return math.pow(p_x * 2.0, -p_c) * 0.5
        else:
            return (1.0 - math.pow(1.0 - (p_x - 0.5) * 2.0, -p_c)) * 0.5 + 0.5
    else:
        return 0 # no ease (raw)

proc snapped*(value: float32, step: float32): float32 {.inline.} =
    if step != 0.0:
        return math.floor(value / step + 0.5) * step
    return value

proc deg_to_rad*(value: float32): float32 {.inline.} =
    return value * (PI / 180.0)

proc rad_to_deg*(value: float32): float32 {.inline.} =
    return value * (180.0 / PI)

proc lerp*(p_from, p_to, p_weight: float32): float32 {.inline.} =
    return p_from + (p_to - p_from) * p_weight

proc cubic_interpolate*(p_from, p_to, p_pre, p_post, p_weight: float32): float32 {.inline.} =
    return 0.5 *
        ((p_from * 2.0) +
            (-p_pre + p_to) * p_weight +
            (2.0 * p_pre - 5.0 * p_from + 4.0 * p_to - p_post) * (p_weight * p_weight) +
            (-p_pre + 3.0 * p_from - 3.0 * p_to + p_post) * (p_weight * p_weight * p_weight))

proc cubic_interpolate_angle*(p_from, p_to, p_pre, p_post, p_weight: float32): float32 {.inline.} =
    let from_rot: float32 = math.mod(p_from, TAU)
    let pre_diff: float32 = math.mod(p_pre - from_rot, TAU)
    let pre_rot: float32 = from_rot + math.mod(2.0f * pre_diff, TAU) - pre_diff
    let to_diff: float32 = math.mod(p_to - from_rot, TAU)
    let to_rot: float32 = from_rot + math.mod(2.0f * to_diff, TAU) - to_diff
    let post_diff: float32 = math.mod(p_post - to_rot, TAU)
    let post_rot: float32 = to_rot + math.mod(2.0f * post_diff, TAU) - post_diff
    return cubic_interpolate(from_rot, to_rot, pre_rot, post_rot, p_weight)

proc cubic_interpolate_in_time*(p_from, p_to, p_pre, p_post, p_weight, p_to_t, p_pre_t, p_post_t: float32): float32 {.inline.} =
    #/* Barry-Goldman method */
    let t: float32 = lerp(0.0f, p_to_t, p_weight)
    let a1: float32 = lerp(p_pre, p_from, if p_pre_t == 0: 0.0 else: (t - p_pre_t) / -p_pre_t)
    let a2: float32 = lerp(p_from, p_to, if p_to_t == 0: 0.5 else: t / p_to_t)
    let a3: float32 = lerp(p_to, p_post, if p_post_t - p_to_t == 0: 1.0 else: (t - p_to_t) / (p_post_t - p_to_t))
    let b1: float32 = lerp(a1, a2, if p_to_t - p_pre_t == 0: 0.0 else: (t - p_pre_t) / (p_to_t - p_pre_t))
    let b2: float32 = lerp(a2, a3, if p_post_t == 0: 1.0 else: t / p_post_t)
    if p_to_t == 0:
        return lerp(b1, b2, 0.5)
    else:
        return lerp(b1, b2, t / p_to_t)

proc cubic_interpolate_angle_in_time*(p_from, p_to, p_pre, p_post, p_weight, p_to_t, p_pre_t, p_post_t: float32): float32 {.inline.} =
    let from_rot: float32 = math.mod(p_from, TAU)
    let pre_diff: float32 = math.mod(p_pre - from_rot, TAU)
    let pre_rot: float32 = from_rot + math.mod(2.0 * pre_diff, TAU) - pre_diff
    let to_diff: float32 = math.mod(p_to - from_rot, TAU)
    let to_rot: float32 = from_rot + math.mod(2.0 * to_diff, TAU) - to_diff
    let post_diff: float32 = math.mod(p_post - to_rot, TAU)
    let post_rot: float32 = to_rot + math.mod(2.0 * post_diff, TAU) - post_diff
    return cubic_interpolate_in_time(from_rot, to_rot, pre_rot, post_rot, p_weight, p_to_t, p_pre_t, p_post_t)

proc bezier_interpolate*(p_start, p_control_1, p_control_2, p_end, p_t: float32): float32 {.inline.} =
    #/* Formula from Wikipedia article on Bezier curves. */
    let omt: float32 = (1.0 - p_t)
    let omt2: float32 = omt * omt
    let omt3: float32 = omt2 * omt
    let t2: float32 = p_t * p_t
    let t3: float32 = t2 * p_t
    return p_start * omt3 + p_control_1 * omt2 * p_t * 3.0 + p_control_2 * omt * t2 * 3.0 + p_end * t3

proc bezier_derivative*(p_start, p_control_1, p_control_2, p_end, p_t: float32): float32 {.inline.} =
    #/* Formula from Wikipedia article on Bezier curves. */
    let omt: float32 = (1.0f - p_t)
    let omt2: float32 = omt * omt
    let t2: float32 = p_t * p_t
    let d: float32 = (p_control_1 - p_start) * 3.0 * omt2 + (p_control_2 - p_control_1) * 6.0 * omt * p_t + (p_end - p_control_2) * 3.0 * t2
    return d

proc angle_difference*(p_from, p_to: float32): float32 {.inline.} =
    let difference: float32 = math.mod(p_to - p_from, TAU)
    return math.mod(2.0 * difference, TAU) - difference

proc lerp_angle*(p_from, p_to, p_weight: float32): float32 {.inline.} =
    return p_from + angle_difference(p_from, p_to) * p_weight

proc inverse_lerp*(p_from, p_to, p_value: float32): float32 {.inline.} =
    return (p_value - p_from) / (p_to - p_from)

proc remap*(p_value, p_istart, p_istop, p_ostart, p_ostop: float32): float32 {.inline.} =
    return lerp(p_ostart, p_ostop, inverse_lerp(p_istart, p_istop, p_value))

proc is_equal_approx*(p_left, p_right: float32): bool {.inline.} =
    # Check for exact equality first, required to handle "infinity" values.
    if p_left == p_right:
        return true
    # Then check for approximate equality.
    let tolerance: float32 = CMP_EPSILON * abs(p_left)
    if tolerance < CMP_EPSILON:
        return abs(p_left - p_right) < CMP_EPSILON
    return abs(p_left - p_right) < tolerance

proc is_zero_approx*(p_value: float32): bool {.inline.} =
    return abs(p_value) < CMP_EPSILON

proc smoothstep*(p_from, p_to, p_s: float32): float32 {.inline.} =
    if is_equal_approx(p_from, p_to):
        if p_from <= p_to:
            return if p_s <= p_from: 0.0 else: 1.0
        else:
            return if p_s <= p_to: 1.0 else: 0.0
    let s: float32 = clamp((p_s - p_from) / (p_to - p_from), 0.0, 1.0)
    return s * s * (3.0 - 2.0 * s)

proc move_toward*(p_from, p_to, p_delta: float32): float32 {.inline.} =
    return if abs(p_to - p_from) <= p_delta: p_to else: p_from + float32(sgn(p_to - p_from)) * p_delta

proc rotate_toward*(p_from, p_to, p_delta: float32): float32 {.inline.} =
    let difference: float32 = angle_difference(p_from, p_to)
    let abs_difference: float32 = abs(difference)
    #// When `p_delta < 0` move no further than to PI radians away from `p_to` (as PI is the max possible angle distance).
    return p_from + clamp(p_delta, abs_difference - PI, abs_difference) * (if difference >= 0.0: 1.0 else: -1.0)

proc linear_to_db*(p_linear: float32): float32 {.inline.} =
    return log2(p_linear) * 8.6858896380650365530225783783321

proc db_to_linear*(p_db: float32): float32 {.inline.} =
    return exp(p_db * 0.11512925464970228420089957273422)

proc wrapf*(p_value, p_min, p_max: float32): float32 {.inline.} =
    let rng: float32 = p_max - p_min
    if (is_zero_approx(rng)):
        return p_min
    let result: float32 = p_value - (rng * math.floor((p_value - p_min) / rng))
    if (is_equal_approx(result, p_max)):
        return p_min
    return result

proc wrapi*(v, minv, maxv: int32): int32 {.inline.} =
    let rng = maxv - minv
    if rng == 0:
        return minv
    minv + ((v - minv) mod rng + rng) mod rng

proc fract*(p_value: float32): float32 {.inline.} =
    return p_value - floor(p_value)

proc pingpong*(p_value, p_length: float32): float32 {.inline.} =
    return if (p_length != 0.0): abs(fract((p_value - p_length) / (p_length * 2.0)) * p_length * 2.0 - p_length) else: 0.0
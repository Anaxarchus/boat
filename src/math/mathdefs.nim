#************************************************************************#
#  math_defs.nim                                                         #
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

import math

# Math constants
const
  SQRT2*: float32  = 1.4142135623730950488016887242
  SQRT3*: float32  = 1.7320508075688772935274463415059
  SQRT12*: float32 = 0.7071067811865475244008443621048490
  SQRT13*: float32 = 0.57735026918962576450914878050196
  LN2*: float32    = 0.6931471805599453094172321215
  TAU*: float32    = 6.2831853071795864769252867666
  PI*: float32     = 3.1415926535897932384626433833
  E*: float32      = 2.7182818284590452353602874714
  INF*: float32    = Inf
  NaN*: float32    = NaN

# Comparison tolerances
const
  CMP_EPSILON*: float32  = 0.00001
  CMP_EPSILON2*: float32 = CMP_EPSILON * CMP_EPSILON

  CMP_NORMALIZE_TOLERANCE*: float32      = 0.000001
  CMP_POINT_IN_PLANE_EPSILON*: float32   = 0.00001

  UNIT_EPSILON*: float32 = 0.00001
  MATH_CHECKS* = true

# Enums
type
  ClockDirection* = enum
    CLOCKWISE,
    COUNTERCLOCKWISE

  Orientation* = enum
    HORIZONTAL,
    VERTICAL

  HorizontalAlignment* = enum
    HORIZONTAL_ALIGNMENT_LEFT,
    HORIZONTAL_ALIGNMENT_CENTER,
    HORIZONTAL_ALIGNMENT_RIGHT,
    HORIZONTAL_ALIGNMENT_FILL

  VerticalAlignment* = enum
    VERTICAL_ALIGNMENT_TOP,
    VERTICAL_ALIGNMENT_CENTER,
    VERTICAL_ALIGNMENT_BOTTOM,
    VERTICAL_ALIGNMENT_FILL

  Side* = enum
    SIDE_LEFT,
    SIDE_TOP,
    SIDE_RIGHT,
    SIDE_BOTTOM

  Corner* = enum
    CORNER_TOP_LEFT,
    CORNER_TOP_RIGHT,
    CORNER_BOTTOM_RIGHT,
    CORNER_BOTTOM_LEFT

  EulerOrder* = enum
    XYZ,
    XZY,
    YXZ,
    YZX,
    ZXY,
    ZYX
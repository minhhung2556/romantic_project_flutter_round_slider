# Romantic Project - Flutter Round Slider

A round slider that you drag up and down along a ruler-style circle. The circle, the step lines and the glow are fully customizable.

![Demo](./demo.gif)

## Features

- **Drag to change:** drag vertically and the ruler rotates; the value goes from `0` to `1`.
- **Animated changes:** when your app sets a new `value`, the ruler rotates smoothly to it.
- **Two alignments:** show the visible part of the circle on the left or on the right.
- **Customizable:** radius, visible area, friction, border, step lines and glow gradient.

## Usage samples

The [example](https://pub.dev/packages/flutter_round_slider/example) shows two sliders sharing one value. The samples below cover options that the example does not show.

**Change the style**

```dart
RoundSlider(
  value: value,
  onChanged: (v) => setState(() => value = v),
  style: const RoundSliderStyle(
    radius: 120,
    visibleFactor: 0.5,
    stepLineCount: 100,
    borderColor: Colors.teal,
    lineColor: Colors.tealAccent,
    friction: 8,
  ),
)
```

**Use a faster animation**

```dart
RoundSlider(
  value: value,
  onChanged: (v) => setState(() => value = v),
  animationDuration: const Duration(milliseconds: 500),
)
```

## Customization

`RoundSlider`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `value` | `double` | required | The current value, from `0` to `1`. |
| `onChanged` | `ValueChanged<double>` | required | Called with the new value when a drag ends. Your app should store it and pass it back as `value`. |
| `style` | `RoundSliderStyle` | `RoundSliderStyle()` | How the slider is drawn. |
| `animationDuration` | `Duration` | `2000 ms` | The duration of the animation when `value` changes. |

`RoundSliderStyle`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `radius` | `double` | `150.0` | Radius of the circle. The widget height is `radius * 2`. |
| `visibleFactor` | `double` | `0.4` | Factor of the circle diameter that is visible, greater than `0` and up to `1`. |
| `alignment` | `RoundSliderAlignment` | `right` | `left` or `right`. Which side of the circle is visible. |
| `friction` | `double` | `5.0` | Friction of sliding. The larger it is, the harder to slide. |
| `stepLineCount` | `int` | `150` | Number of lines around the circle. Must be a multiple of 5 and at least 10. |
| `lineLengths` | `List<double>` | `[10, 14, 20]` | Line lengths. Lines at index % 10 == 0 use the third length, index % 5 == 0 the second, and the others the first. |
| `lineColor` | `Color` | `Colors.white` | Color of the step lines. |
| `lineStroke` | `double` | `1.0` | Stroke width of the step lines. |
| `lineMargin` | `double` | `4.0` | Margin between the step lines and the border circle. |
| `borderColor` | `Color` | `Colors.pinkAccent` | Color of the border circle. |
| `borderStroke` | `double` | `3.0` | Stroke width of the border circle. |
| `glowDistance` | `double` | `30.0` | How far the glow gradient spreads beyond the circle. |
| `glowColorStops` | `List<Color>` | transparent / pink glow | Colors of the glow radial gradient. |
| `glowStops` | `List<double>` | `[0, 0.01, 0.85, 1]` | Stops of the glow radial gradient. |

## Development environment

```
Flutter 3.50.1 (channel stable), Dart 3.14.0
```

Requires Flutter >= 3.47.0. This package uses [`material_ui`](https://pub.dev/packages/material_ui) instead of `package:flutter/material.dart`. If your app still imports `package:flutter/material.dart`, see the [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).

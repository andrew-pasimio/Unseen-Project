import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:unseen_app/pages/device_manager.dart';

const _buttonWidthFactor = 0.15;
const _settingsButtonCount = 3;
const _settingsGapFactor = 1 / 8;
const _sand = Color(0xFFCDB499);
const _sageLight = Color(0xFFB8C5B9);
const _sage = Color(0xFF8AA494);
const _teal = Color(0xFF78AAA1);
const _palette = <Color>[_sand, _sageLight, _sage, _teal];

double _buttonSize(BuildContext context) {
  final screenSize = MediaQuery.sizeOf(context);
  final settingsColumnFactor = _settingsButtonCount + 2 * _settingsGapFactor;
  final availableHeight = screenSize.height - 64;

  return math
      .min(
        screenSize.width * _buttonWidthFactor,
        availableHeight / settingsColumnFactor,
      )
      .toDouble();
}

//
class Moods extends StatelessWidget {
  const Moods({super.key});

  @override
  Widget build(BuildContext context) {
    final leafSize = _buttonSize(context);
    final gap = leafSize / 6;

    return Center(
      child: SizedBox(
        width: leafSize * 2 + gap,
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  width: leafSize,
                  child: const Mood(
                    name: 'Happy',
                    icon: Icons.face,
                    direction: 0,
                    color: _sand,
                  ),
                ),
                SizedBox(width: gap),
                SizedBox(
                  width: leafSize,
                  child: const Mood(
                    name: 'Sad',
                    icon: Icons.face,
                    direction: 1,
                    color: _sageLight,
                  ),
                ),
              ],
            ),
            SizedBox(height: gap),
            Row(
              children: [
                SizedBox(
                  width: leafSize,
                  child: const Mood(
                    name: 'Angry',
                    icon: Icons.face,
                    direction: 1,
                    color: _sage,
                  ),
                ),
                SizedBox(width: gap),
                SizedBox(
                  width: leafSize,
                  child: const Mood(
                    name: 'Surprised',
                    icon: Icons.face,
                    direction: 0,
                    color: _teal,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    final buttonSize = _buttonSize(context);
    final gap = buttonSize * _settingsGapFactor;

    return Column(
      children: [
        LeafButton(
          direction: 0,
          icon: Icons.settings,
          size: buttonSize,
          color: _sand,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DeviceManagerPage()),
            );
          },
        ),
        SizedBox(height: gap),
        LeafButton(
          direction: 1,
          icon: Icons.wb_cloudy,
          size: buttonSize,
          color: _sageLight,
          onPressed: () {
            print('Weather button pressed');
          },
        ),
        SizedBox(height: gap),
        LeafButton(
          direction: 0,
          icon: Icons.person,
          size: buttonSize,
          color: _sage,
          onPressed: () {
            print('Profile button pressed');
          },
        ),
      ],
    );
  }
}

class Clock extends StatefulWidget {
  const Clock({super.key, this.style});

  final TextStyle? style;

  @override
  State<Clock> createState() => _ClockState();
}

class _ClockState extends State<Clock> {
  late DateTime _currentTime;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();
    _scheduleNextMinute();
  }

  void _scheduleNextMinute() {
    final now = DateTime.now();
    final nextMinute = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute + 1,
    );

    _timer = Timer(nextMinute.difference(now), () {
      if (!mounted) {
        return;
      }

      setState(() {
        _currentTime = DateTime.now();
      });
      _scheduleNextMinute();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hour = _currentTime.hour.toString().padLeft(2, '0');
    final minute = _currentTime.minute.toString().padLeft(2, '0');

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(hour, style: widget.style),
          const SizedBox(height: 8),
          Text(minute, style: widget.style),
        ],
      ),
    );
  }
}

// A mood object contains the representation of a single mood: a list of settings that need to be met.
// Building the mood widget creates a button that will trigger the mood's associated action when pressed.
class Mood extends StatelessWidget {
  // The list of settings that need to be met for this mood.
  //final List<String> settings; // TODO make this translate to a list of actual setting objects

  final String name; // The name of the mood
  final IconData icon; // The icon representing the mood
  final Color color;

  final int direction;

  const Mood({
    super.key,
    required this.name,
    required this.icon /*required this.settings*/,
    required this.color,
    required this.direction,
  });

  @override
  Widget build(BuildContext context) {
    return LeafToggle(
      direction: direction,
      icon: icon,
      size: _buttonSize(context),
      color: color,
      onPressed: () {
        // Define the action to be triggered when the mood is pressed
        print('Mood $name activated');
      },
    );
  }

  // Removed createElement override as it is not needed for StatelessWidget
}

class LeafSlider extends StatefulWidget {
  const LeafSlider({super.key});

  @override
  State<LeafSlider> createState() => _LeafSliderState();
}

class _LeafSliderState extends State<LeafSlider> {
  double _value = 0.5;

  @override
  Widget build(BuildContext context) {
    final sliderHeight = MediaQuery.sizeOf(context).height * 0.16;

    return SizedBox(
      height: sliderHeight,
      child: Center(
        child: Row(
          children: [
            Icon(
              Icons.light_mode_outlined,
              color: _palette[3],
              size: sliderHeight * 0.1875,
            ),
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: sliderHeight * 0.75,
                  trackShape: const _RectangularTrackShape(),
                  thumbShape: RoundSliderThumbShape(
                    enabledThumbRadius: sliderHeight * 0.125,
                  ),
                  overlayShape: SliderComponentShape.noOverlay,
                  activeTrackColor: _palette[3],
                  inactiveTrackColor: _palette[1],
                  thumbColor: _palette[2],
                ),
                child: Slider(
                  value: _value,
                  onChanged: (value) {
                    setState(() {
                      _value = value;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RectangularTrackShape extends RoundedRectSliderTrackShape {
  const _RectangularTrackShape();

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    double additionalActiveTrackHeight = 0,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final canvas = context.canvas;
    final trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );
    final cornerRadius = trackRect.height / 2;
    final trackPaint = Paint()..color = sliderTheme.inactiveTrackColor!;
    final activePaint = Paint()..color = sliderTheme.activeTrackColor!;

    final trackRRect = BorderRadius.only(
      topLeft: Radius.circular(cornerRadius),
      bottomRight: Radius.circular(cornerRadius),
    ).toRRect(trackRect);
    canvas.drawRRect(trackRRect, trackPaint);
    final activeRect = Rect.fromLTRB(
      trackRect.left,
      trackRect.top,
      thumbCenter.dx,
      trackRect.bottom,
    );
    canvas.drawRRect(
      BorderRadius.only(topLeft: Radius.circular(cornerRadius))
          .toRRect(activeRect),
      activePaint,
    );
  }
}

class LeafToggle extends StatefulWidget {
  final int direction;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double? size;
  final Color color;

  const LeafToggle({
    super.key,
    required this.direction,
    this.icon,
    this.onPressed,
    this.size,
    this.color = _sand,
  });

  @override
  State<LeafToggle> createState() => _LeafToggleState();
}

// TO DO make it toggleable
class _LeafToggleState extends State<LeafToggle> {
  @override
  Widget build(BuildContext context) {
    final size = widget.size ?? _buttonSize(context);
    final cornerRadius = size / 6;
    final borderRadius = BorderRadius.only(
      topLeft: Radius.circular(widget.direction == 1 ? cornerRadius : 0),
      bottomLeft: Radius.circular(widget.direction == 0 ? cornerRadius : 0),
      topRight: Radius.circular(widget.direction == 0 ? cornerRadius : 0),
      bottomRight: Radius.circular(widget.direction == 1 ? cornerRadius : 0),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onPressed,
        borderRadius: borderRadius,
        child: Ink(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: borderRadius,
          ),
          child: widget.icon == null ? null : Icon(widget.icon, size: size / 8),
        ),
      ),
    );
  }
}

// Same as a LeafToggle but without the stateful behavior.
class LeafButton extends StatelessWidget {
  final int direction;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double? size;
  final Color color;
  const LeafButton({
    super.key,
    required this.direction,
    this.icon,
    this.onPressed,
    this.size,
    this.color = _sand,
  });

  @override
  Widget build(BuildContext context) {
    final buttonSize = size ?? _buttonSize(context);
    final cornerRadius = buttonSize / 6;
    final borderRadius = BorderRadius.only(
      topLeft: Radius.circular(direction == 1 ? cornerRadius : 0),
      bottomLeft: Radius.circular(direction == 0 ? cornerRadius : 0),
      topRight: Radius.circular(direction == 0 ? cornerRadius : 0),
      bottomRight: Radius.circular(direction == 1 ? cornerRadius : 0),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: borderRadius,
        child: Ink(
          width: buttonSize,
          height: buttonSize,
          decoration: BoxDecoration(color: color, borderRadius: borderRadius),
          child: icon == null ? null : Icon(icon, size: buttonSize / 8),
        ),
      ),
    );
  }
}

class BackgroundImageWidget extends StatefulWidget {
  const BackgroundImageWidget({super.key, required this.child});

  final Widget child;

  @override
  State<BackgroundImageWidget> createState() => _BackgroundImageWidgetState();
}

class _BackgroundImageWidgetState extends State<BackgroundImageWidget> {
  bool _hasInteracted = false;
  Timer? _sleepTimer;
  // TIMER
  static const duration = Duration(seconds: 30);

  void _wake() {
    _sleepTimer?.cancel();
    if (!_hasInteracted) {
      setState(() {
        _hasInteracted = true;
      });
    }
    _sleepTimer = Timer(duration, () {
      if (!mounted) {
        return;
      }

      setState(() {
        _hasInteracted = false;
      });
    });
  }

  @override
  void dispose() {
    _sleepTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      'lib/materials/images/background_1.jpg',
      fit: BoxFit.cover,
    );

    return Listener(
      onPointerDown: (_) => _wake(),
      child: Stack(
        fit: StackFit.expand,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: _hasInteracted ? 6 : 0),
            duration: const Duration(milliseconds: 500),
            builder: (context, sigma, child) {
              return ClipRect(
                child: Transform.scale(
                  scale: 1 + sigma / 100,
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                    child: child,
                  ),
                ),
              );
            },
            child: image,
          ),
          IgnorePointer(
            ignoring: !_hasInteracted,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: _hasInteracted ? 1 : 0,
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }
}

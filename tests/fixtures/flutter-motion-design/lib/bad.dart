final c = AnimationController(vsync: v)..repeat();
final a = AnimatedBuilder(animation: c, builder: (_, x) => Opacity(opacity: c.value, child: x));
const b = Curves.elasticOut;

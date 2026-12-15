import 'package:flutter/material.dart';
import 'package:school_notice/core/localization/l10n_extension.dart';
import 'package:school_notice/core/theme/theme_context.dart';

/// Pulsing placeholders shown while the first load is running.
class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key});

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  late final Animation<double> _opacity = Tween<double>(begin: 0.45, end: 1)
      .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sp = context.spacing;

    return Semantics(
      label: context.t('a11y.loading'),
      child: ExcludeSemantics(
        child: FadeTransition(
          opacity: _opacity,
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: sp.xs),
            itemCount: 6,
            separatorBuilder: (_, _) => SizedBox(height: sp.sm),
            itemBuilder: (_, _) => const _SkeletonCard(),
          ),
        ),
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final sp = context.spacing;

    return Container(
      padding: EdgeInsets.all(sp.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(sp.radius),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          _Bone(width: 44, height: 44, radius: sp.radiusSm),
          SizedBox(width: sp.sm),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.75,
                  child: _Bone(height: 14, radius: 6),
                ),
                SizedBox(height: 10),
                FractionallySizedBox(
                  widthFactor: 0.4,
                  child: _Bone(height: 11, radius: 6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bone extends StatelessWidget {
  const _Bone({this.width, required this.height, required this.radius});

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.appColors.skeleton,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

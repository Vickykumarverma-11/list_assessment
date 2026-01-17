import 'package:flutter/material.dart';

import '../../domain/entities/product_entity.dart';
import '../theme/app_theme.dart';
import 'cached_product_image.dart';

class AnimatedProductCard extends StatefulWidget {
  final ProductEntity product;
  final VoidCallback onTap;
  final int index;

  const AnimatedProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.index,
  });

  @override
  State<AnimatedProductCard> createState() => _AnimatedProductCardState();
}

class _AnimatedProductCardState extends State<AnimatedProductCard>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  bool _isPressed = false;
  bool _hasAnimated = false;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final shouldAnimate = !_hasAnimated;
    if (!_hasAnimated) {
      _hasAnimated = true;
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: shouldAnimate ? 0.0 : 1.0, end: 1.0),
      duration: shouldAnimate
          ? Duration(milliseconds: 300 + (widget.index * 50))
          : Duration.zero,
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) {
          setState(() => _isPressed = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          margin: const EdgeInsets.only(bottom: 16),
          transform: Matrix4.identity()
            ..setEntry(0, 0, _isPressed ? 0.98 : 1.0)
            ..setEntry(1, 1, _isPressed ? 0.98 : 1.0),
          transformAlignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: _isPressed
                ? AppTheme.cardShadowElevated
                : AppTheme.cardShadow,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Material(
              color: Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    _buildProductImage(),
                    const SizedBox(width: 16),
                    Expanded(child: _buildProductInfo(context)),
                    _buildChevron(context),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductImage() {
    return Hero(
      tag: 'product-image-${widget.product.id}',
      child: CachedProductImage(
        imageUrl: widget.product.imageUrl,
        width: 80,
        height: 80,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Widget _buildProductInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.product.title,
          style: Theme.of(context).textTheme.titleMedium,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        Text(
          '\$${widget.product.price.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: AppTheme.accentColor,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildChevron(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: _isPressed
            ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)
            : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.arrow_forward_ios_rounded,
        size: 16,
        color: _isPressed
            ? Theme.of(context).colorScheme.primary
            : Colors.grey.shade500,
      ),
    );
  }
}

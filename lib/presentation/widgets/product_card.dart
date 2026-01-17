import 'package:flutter/material.dart';

import '../../domain/entities/product_entity.dart';
import '../theme/app_theme.dart';
import 'cached_product_image.dart';

class ProductCard extends StatefulWidget {
  final ProductEntity product;
  final VoidCallback onTap;
  final int index;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.index,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard>
    with AutomaticKeepAliveClientMixin {
  bool _isPressed = false;
  bool _hasAnimated = false;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final shouldAnimate = !_hasAnimated;
    if (!_hasAnimated) _hasAnimated = true;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: shouldAnimate ? 0.0 : 1.0, end: 1.0),
      duration: shouldAnimate
          ? Duration(milliseconds: 350 + (widget.index * 40))
          : Duration.zero,
      curve: Curves.easeOutCubic,
      builder: (context, animValue, child) {
        return Transform.translate(
          offset: Offset(0, 24 * (1 - animValue)),
          child: Opacity(opacity: animValue, child: child),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: _buildCard(context),
      ),
    );
  }

  Widget _buildCard(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: _isPressed
            ? AppTheme.cardShadowElevated
            : AppTheme.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: widget.onTap,
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          borderRadius: BorderRadius.circular(14),
          splashColor: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.08),
          highlightColor: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.04),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _buildImage(),
                const SizedBox(width: 14),
                Expanded(child: _buildInfo(context)),
                const SizedBox(width: 8),
                _buildChevron(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Hero(
      tag: 'product-image-${widget.product.id}',
      child: CachedProductImage(
        imageUrl: widget.product.imageUrl,
        width: 76,
        height: 76,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _buildInfo(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          widget.product.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            height: 1.25,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),

        Text(
          '\$${widget.product.price.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppTheme.accentColor,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildChevron(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.chevron_right_rounded,
        size: 20,
        color: Colors.grey.shade400,
      ),
    );
  }
}

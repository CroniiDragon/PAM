import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../data/models/models.dart';
import '../widgets/app_network_image.dart';
import '../widgets/favorite_button.dart';
import '../widgets/product_card.dart' show productHeroTag;

/// Deschide ecranul de detalii pentru [product].
void openProductDetails(BuildContext context, Product product,
    {String heroScope = ''}) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) =>
          ProductDetailsScreen(product: product, heroScope: heroScope),
    ),
  );
}

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  final String heroScope;

  const ProductDetailsScreen(
      {super.key, required this.product, this.heroScope = ''});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  // Selecțiile sunt stare locală de UI, nu au nevoie de Cubit.
  late String? _selectedColorId =
      widget.product.colors.isEmpty ? null : widget.product.colors.first.id;
  late String? _selectedSize = _firstAvailableSize();
  bool _descriptionExpanded = false;

  String? _firstAvailableSize() {
    final p = widget.product;
    for (final s in p.sizes) {
      if (p.sizeAvailability[s] ?? true) return s;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalii produs'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FavoriteButton(productId: p.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          _Gallery(product: p, heroScope: widget.heroScope),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Header(product: p),
                if (!p.hasDetails)
                  const Padding(
                    padding: EdgeInsets.only(top: 24),
                    child: Text(
                      'Detaliile suplimentare nu sunt disponibile pentru acest produs.',
                      style: TextStyle(color: AppTheme.muted),
                    ),
                  )
                else ...[
                  if (p.description.isNotEmpty) _description(p),
                  if (p.colors.isNotEmpty) _colors(p),
                  if (p.sizes.isNotEmpty) _sizes(p),
                  if (p.ratingBreakdown.isNotEmpty) _ratings(p),
                  if (p.reviews.isNotEmpty) _reviews(p),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, Widget child) => Padding(
        padding: const EdgeInsets.only(top: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700, color: AppTheme.ink)),
            const SizedBox(height: 12),
            child,
          ],
        ),
      );

  Widget _description(Product p) => _section(
        'Descriere',
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              p.description,
              maxLines: _descriptionExpanded ? null : 3,
              overflow: _descriptionExpanded ? null : TextOverflow.ellipsis,
              style: const TextStyle(color: AppTheme.muted, height: 1.4),
            ),
            GestureDetector(
              onTap: () =>
                  setState(() => _descriptionExpanded = !_descriptionExpanded),
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  _descriptionExpanded ? 'Mai puțin' : 'Citește mai mult',
                  style: const TextStyle(
                      color: AppTheme.accent, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      );

  Widget _colors(Product p) => _section(
        'Culoare',
        Wrap(
          spacing: 12,
          children: [
            for (final c in p.colors)
              GestureDetector(
                onTap: () => setState(() => _selectedColorId = c.id),
                child: Tooltip(
                  message: c.name,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(c.argb),
                      border: Border.all(
                        color: c.id == _selectedColorId
                            ? AppTheme.accent
                            : const Color(0xFFE5E7EB),
                        width: c.id == _selectedColorId ? 3 : 1,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );

  Widget _sizes(Product p) => _section(
        'Mărime',
        Wrap(
          spacing: 8,
          children: [
            for (final s in p.sizes)
              ChoiceChip(
                label: Text(s),
                selected: s == _selectedSize,
                showCheckmark: false,
                labelStyle: TextStyle(
                  color: s == _selectedSize ? Colors.white : AppTheme.ink,
                ),
                onSelected: (p.sizeAvailability[s] ?? true)
                    ? (_) => setState(() => _selectedSize = s)
                    : null,
              ),
          ],
        ),
      );

  Widget _ratings(Product p) => _section(
        'Rating',
        Column(
          children: [
            for (final r in p.ratingBreakdown)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  children: [
                    SizedBox(width: 16, child: Text('${r.stars}')),
                    const Icon(Icons.star_rounded,
                        size: 16, color: Color(0xFFFFB400)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: r.percentage / 100,
                          minHeight: 8,
                          color: const Color(0xFFFFB400),
                          backgroundColor: const Color(0xFFF1F2F4),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 44,
                      child: Text('${r.percentage}%',
                          textAlign: TextAlign.end,
                          style: const TextStyle(color: AppTheme.muted)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );

  Widget _reviews(Product p) => _section(
        'Recenzii (${p.reviewCount})',
        Column(
          children: [for (final r in p.reviews) _ReviewTile(review: r)],
        ),
      );
}

class _Gallery extends StatefulWidget {
  final Product product;
  final String heroScope;
  const _Gallery({required this.product, required this.heroScope});

  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    // Prima imagine = cea din card (pentru animația Hero).
    final images = [
      p.imageUrl,
      ...p.galleryImageUrls.where((u) => u != p.imageUrl),
    ];
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: PageView.builder(
            itemCount: images.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (_, i) {
              final image = AppNetworkImage(url: images[i]);
              return i == 0
                  ? Hero(tag: productHeroTag(p.id, widget.heroScope), child: image)
                  : image;
            },
          ),
        ),
        if (images.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < images.length; i++)
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i == _page
                          ? AppTheme.ink
                          : const Color(0xFFD1D5DB),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final Product product;
  const _Header({required this.product});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(product.name,
                  style: t.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800, color: AppTheme.ink)),
            ),
            Text(product.priceLabel,
                style: t.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800, color: AppTheme.ink)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Color(0xFFFFB400)),
            const SizedBox(width: 4),
            Text(product.rating.toStringAsFixed(1),
                style: const TextStyle(fontWeight: FontWeight.w700)),
            if (product.ratingCount > 0) ...[
              const SizedBox(width: 6),
              Text('(${product.ratingCount} evaluări)',
                  style: const TextStyle(color: AppTheme.muted)),
            ],
            const Spacer(),
            Chip(
              label: Text(product.category),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ],
    );
  }
}

class _ReviewTile extends StatelessWidget {
  final Review review;
  const _ReviewTile({required this.review});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipOval(
            child: AppNetworkImage(url: review.avatarUrl, width: 44, height: 44),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(review.author,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                    ),
                    Text(review.createdAtLabel,
                        style: const TextStyle(
                            color: AppTheme.muted, fontSize: 12)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 16, color: Color(0xFFFFB400)),
                    Text(' ${review.rating.toStringAsFixed(1)}',
                        style: const TextStyle(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(review.text,
                    style: const TextStyle(color: AppTheme.muted, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamro_deals/data/home_dashboard_mock_data.dart';
import 'package:hamro_deals/theme/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class MarketplaceProductCard extends StatelessWidget {
  const MarketplaceProductCard({
    super.key,
    required this.listing,
    required this.isSaved,
    required this.onSave,
  });

  final ProductListing listing;
  final bool isSaved;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08162C4B),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 146,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildImage(),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      child: InkWell(
                        onTap: onSave,
                        customBorder: const CircleBorder(),
                        child: SizedBox(
                          width: 30,
                          height: 30,
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/icons/home_listing_heart.svg',
                              width: 16,
                              height: 16,
                              colorFilter: isSaved
                                  ? const ColorFilter.mode(
                                      AppTheme.blue,
                                      BlendMode.srcIn,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _formatNpr(listing.priceNpr),
                    style: const TextStyle(color: AppTheme.navy, fontSize: 17),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    listing.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppTheme.navy, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/home_map_pin.svg',
                        width: 11,
                        height: 11,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          listing.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppTheme.muted,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        listing.condition,
                        style: const TextStyle(
                          color: AppTheme.muted,
                          fontSize: 10,
                        ),
                      ),
                      Text(
                        listing.postedAt,
                        style: const TextStyle(
                          color: AppTheme.muted,
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                  if (listing.isVerifiedSeller) ...[
                    const SizedBox(height: 9),
                    const Divider(height: 1, color: AppTheme.border),
                    const SizedBox(height: 9),
                    Row(
                      children: [
                        SvgPicture.asset(
                          'assets/icons/home_seller_verified.svg',
                          width: 12,
                          height: 12,
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'Verified seller',
                          style: TextStyle(
                            color: Color(0xFF237357),
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (listing.imageUrl != null) {
      return Image.network(
        listing.imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _imagePlaceholder(),
      );
    }

    return Image.asset(
      listing.imageAsset,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => _imagePlaceholder(),
    );
  }

  Widget _imagePlaceholder() {
    return const ColoredBox(
      color: AppTheme.surfaceMuted,
      child: Center(
        child: Icon(Icons.image_outlined, color: AppTheme.muted, size: 36),
      ),
    );
  }
}

String _formatNpr(int amount) {
  final digits = amount.toString();
  if (digits.length <= 3) return 'NPR $digits';

  var leadingDigits = digits.substring(0, digits.length - 3);
  final groups = <String>[];
  while (leadingDigits.length > 2) {
    groups.insert(0, leadingDigits.substring(leadingDigits.length - 2));
    leadingDigits = leadingDigits.substring(0, leadingDigits.length - 2);
  }
  groups.insert(0, leadingDigits);

  return 'NPR ${groups.join(',')},${digits.substring(digits.length - 3)}';
}

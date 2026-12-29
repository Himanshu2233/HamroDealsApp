import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamro_deals/data/home_dashboard_mock_data.dart';
import 'package:hamro_deals/pages/login_page.dart';
import 'package:hamro_deals/pages/sign_up_page.dart';
import 'package:hamro_deals/theme/theme_data.dart';
import 'package:hamro_deals/widgets/marketplace_product_card.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({required this.onSellTap, super.key});

  final VoidCallback onSellTap;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Set<String> _savedListingIds = {};
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildDiscovery(),
          const SizedBox(height: 30),
          _buildCategories(),
          for (final collection in HomeDashboardMockData.collections)
            if (_matchingListings(collection.listings).isNotEmpty) ...[
              const SizedBox(height: 30),
              _buildCollection(collection),
            ],
          const SizedBox(height: 30),
          _buildPopularCategories(),
          const SizedBox(height: 30),
          _buildSafetyGuide(),
          const SizedBox(height: 22),
          _buildSellerInvitation(),
          const SizedBox(height: 28),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildDiscovery() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/home_map_pin.svg',
                    width: 15,
                    height: 15,
                  ),
                  const SizedBox(width: 6),
                  const Flexible(
                    child: Text(
                      'Kathmandu, Nepal',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppTheme.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  SvgPicture.asset(
                    'assets/icons/home_chevron_down.svg',
                    width: 11,
                    height: 11,
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const LoginPage()),
              ),
              style: TextButton.styleFrom(
                foregroundColor: AppTheme.blue,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(0, 38),
              ),
              child: const Text('Login', style: TextStyle(fontSize: 12)),
            ),
            OutlinedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const SignUpPage()),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.navy,
                side: const BorderSide(color: AppTheme.border),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                minimumSize: const Size(0, 38),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Register', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 48,
          child: TextField(
            onChanged: (value) => setState(() => _searchQuery = value.trim()),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'What are you looking for?',
              hintStyle: const TextStyle(color: AppTheme.muted, fontSize: 13),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(14),
                child: SvgPicture.asset(
                  'assets/icons/home_search.svg',
                  width: 18,
                  height: 18,
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: const BorderSide(color: AppTheme.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: const BorderSide(color: AppTheme.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: const BorderSide(color: AppTheme.blue),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 130,
                child: Image.asset(
                  HomeDashboardMockData.heroImageAsset,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                color: AppTheme.surfaceMuted,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "NEPAL'S LOCAL MARKETPLACE",
                      style: TextStyle(
                        color: AppTheme.blue,
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Great finds. Closer to home.',
                      style: TextStyle(
                        color: AppTheme.navy,
                        fontSize: 22,
                        height: 1.16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Buy, sell and connect with real people in your neighborhood.',
                      style: TextStyle(
                        color: AppTheme.muted,
                        fontSize: 11,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: widget.onSellTap,
                      icon: SvgPicture.asset(
                        'assets/icons/home_plus.svg',
                        width: 15,
                        height: 15,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                      label: const Text(
                        'Sell Something',
                        style: TextStyle(fontSize: 11),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.blue,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Explore categories'),
        const SizedBox(height: 18),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: HomeDashboardMockData.categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            mainAxisExtent: 70,
            mainAxisSpacing: 12,
            crossAxisSpacing: 6,
          ),
          itemBuilder: (context, index) {
            final category = HomeDashboardMockData.categories[index];
            return Column(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceMuted,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    category.iconAsset,
                    width: 22,
                    height: 22,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  category.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppTheme.navy, fontSize: 9),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildCollection(ProductCollection collection) {
    final listings = _matchingListings(collection.listings);
    if (listings.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionHeading(collection.title, subtitle: collection.subtitle),
        const SizedBox(height: 14),
        _buildListingRow(listings),
      ],
    );
  }

  Widget _buildPopularCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionHeading('Popular categories'),
        const SizedBox(height: 14),
        for (final category in HomeDashboardMockData.popularCategories) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppTheme.border),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceMuted,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    category.iconAsset,
                    width: 20,
                    height: 20,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.name,
                        style: const TextStyle(
                          color: AppTheme.navy,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        category.listingCount!,
                        style: const TextStyle(
                          color: AppTheme.muted,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                SvgPicture.asset(
                  'assets/icons/home_chevron_right.svg',
                  width: 15,
                  height: 15,
                ),
              ],
            ),
          ),
          if (category != HomeDashboardMockData.popularCategories.last)
            const SizedBox(height: 9),
        ],
      ],
    );
  }

  Widget _buildSafetyGuide() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle('Good deals. Peace of mind.'),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.safetySurface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/home_shield_check.svg',
                    width: 17,
                    height: 17,
                  ),
                  const SizedBox(width: 9),
                  const Text(
                    'A safer way to deal',
                    style: TextStyle(
                      color: AppTheme.navy,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _safetyTip('Meet in a safe, public place.'),
              const SizedBox(height: 8),
              _safetyTip('Inspect the item before you pay.'),
              const SizedBox(height: 8),
              _safetyTip('Never send money in advance.'),
              const SizedBox(height: 12),
              const Text(
                'Read our safety guide  →',
                style: TextStyle(
                  color: AppTheme.blue,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _safetyTip(String text) {
    return Row(
      children: [
        SvgPicture.asset('assets/icons/home_check.svg', width: 13, height: 13),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: AppTheme.muted, fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _buildSellerInvitation() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceMuted,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Make room for something new.',
            style: TextStyle(
              color: AppTheme.navy,
              fontSize: 21,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Give your pre-loved things a new home. Your first listing is just a few taps away.',
            style: TextStyle(color: AppTheme.muted, fontSize: 12, height: 1.55),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: FilledButton(
              onPressed: widget.onSellTap,
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Sell Something',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 22,
          runSpacing: 12,
          children: [
            _footerLink('Help center'),
            _footerLink('Safety tips'),
            _footerLink('About us'),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _socialIcon('assets/icons/home_facebook.svg', 'Facebook'),
            const SizedBox(width: 16),
            _socialIcon('assets/icons/home_instagram.svg', 'Instagram'),
            const SizedBox(width: 16),
            _socialIcon('assets/icons/home_youtube.svg', 'YouTube'),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          '© 2026 HamroDeal · Privacy · Terms',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppTheme.muted, fontSize: 10),
        ),
      ],
    );
  }

  Widget _footerLink(String label) {
    return Text(
      label,
      style: const TextStyle(color: AppTheme.muted, fontSize: 11),
    );
  }

  Widget _socialIcon(String asset, String label) {
    return Semantics(
      label: label,
      child: SvgPicture.asset(asset, width: 18, height: 18),
    );
  }

  Widget _buildListingRow(List<ProductListing> listings) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _productCard(listings[0])),
        const SizedBox(width: 12),
        Expanded(
          child: listings.length > 1
              ? _productCard(listings[1])
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _productCard(ProductListing listing) {
    return MarketplaceProductCard(
      listing: listing,
      isSaved: _savedListingIds.contains(listing.id),
      onSave: () {
        setState(() {
          if (!_savedListingIds.add(listing.id)) {
            _savedListingIds.remove(listing.id);
          }
        });
      },
    );
  }

  List<ProductListing> _matchingListings(List<ProductListing> listings) {
    final query = _searchQuery.toLowerCase();
    if (query.isEmpty) return listings;

    return listings
        .where(
          (listing) =>
              listing.title.toLowerCase().contains(query) ||
              listing.category.toLowerCase().contains(query) ||
              listing.location.toLowerCase().contains(query),
        )
        .toList();
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppTheme.navy,
        fontSize: 17,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _sectionHeading(String title, {String? subtitle}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle(title),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: AppTheme.muted, fontSize: 10),
                ),
              ],
            ],
          ),
        ),
        const Text(
          'View all',
          style: TextStyle(
            color: AppTheme.blue,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 4),
        SvgPicture.asset(
          'assets/icons/home_arrow_right.svg',
          width: 13,
          height: 13,
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../models/models.dart';
import '../theme/theme.dart';
import 'festival_detail_screen.dart';

/// Explore Festivals screen with live search, category filtering, visual
/// festival cards, and navigation to [FestivalDetailScreen].
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
    'Harvest',
    'Lights',
    'Devotional',
    'Spring',
  ];

  static const List<FestivalModel> _festivals = [
    FestivalModel(
      id: 'pongal',
      name: 'Thai Pongal',
      category: 'Harvest',
      month: 'January',
      shortDescription:
          'Four-day South Indian harvest festival celebrating abundance, sun, and gratitude.',
      fullDescription:
          'Thai Pongal is a joyous harvest festival celebrated across Tamil Nadu '
          'and South India. Families prepare sweet Pongal in earthen pots until it '
          'overflows, draw intricate kolams at their doorsteps, and honor the Sun '
          'God, nature, and cattle for a bountiful year.',
      traditions: [
        'Drawing vibrant Sikku and Pulli kolams at sunrise',
        'Boiling sweet Pongal in a decorated clay pot with turmeric leaves',
        'Celebrating Mattu Pongal to thank farm animals',
        'Family outings and feasts on Kaanum Pongal',
      ],
      accentColor: Color(0xFF9C5214),
      icon: Icons.wb_sunny_rounded,
    ),
    FestivalModel(
      id: 'deepavali',
      name: 'Deepavali',
      category: 'Lights',
      month: 'October / November',
      shortDescription:
          'The festival of lights symbolizing the triumph of good over darkness.',
      fullDescription:
          'Deepavali illuminates homes across India with rows of glowing clay '
          'diyas, colorful rangoli patterns, and festive sweets. It brings families '
          'together for oil baths, new traditional attire, Lakshmi pooja, and joyful '
          'evening celebrations.',
      traditions: [
        'Lighting earthen clay lamps (diyas) around the home',
        'Traditional Ganga Snanam oil bath at dawn',
        'Sharing homemade murukku, laddoo, and festive sweets',
        'Evening pooja for prosperity and peace',
      ],
      accentColor: Color(0xFF8C2D19),
      icon: Icons.local_fire_department_rounded,
    ),
    FestivalModel(
      id: 'navaratri',
      name: 'Navaratri & Golu',
      category: 'Devotional',
      month: 'September / October',
      shortDescription:
          'Nine sacred nights honoring the divine feminine with music, dance, and Golu.',
      fullDescription:
          'Navaratri celebrates Goddess Durga, Lakshmi, and Saraswati across nine '
          'vibrant evenings. In South India, homes display tiered Golu dolls, '
          'invite neighbors for devotional songs, and offer sundal prasadam.',
      traditions: [
        'Arranging odd-numbered steps of traditional Golu dolls',
        'Inviting family and friends for evening bhajans and thamboolam',
        'Preparing a different sundal offering each day',
        'Celebrating Ayudha Pooja and Vijayadashami for new beginnings',
      ],
      accentColor: Color(0xFF6B1839),
      icon: Icons.temple_hindu_rounded,
    ),
    FestivalModel(
      id: 'holi',
      name: 'Holi',
      category: 'Spring',
      month: 'March',
      shortDescription:
          'Vibrant festival of colors welcoming spring with joy and togetherness.',
      fullDescription:
          'Holi marks the arrival of spring and celebrates unity, forgiveness, and '
          'joy. On the eve of Holi, communities gather around the Holika bonfire, '
          'followed the next day by playful splashes of gulal, music, and festive treats.',
      traditions: [
        'Lighting the ceremonial Holika Dahan bonfire',
        'Playing with organic colored powders (gulal)',
        'Sharing gujiya, thandai, and festive delicacies',
        'Visiting relatives to mend bonds and spread cheer',
      ],
      accentColor: Color(0xFF8A2B5E),
      icon: Icons.palette_rounded,
    ),
    FestivalModel(
      id: 'onam',
      name: 'Onam',
      category: 'Harvest',
      month: 'August / September',
      shortDescription:
          'Kerala’s grand harvest celebration with floral pookkalams and Onam Sadhya.',
      fullDescription:
          'Onam honors the legendary King Mahabali and celebrates Kerala’s rich '
          'cultural heritage. Families craft intricate floral carpets (pookkalam), '
          'wear traditional kasavu attire, and enjoy a sumptuous banana-leaf feast.',
      traditions: [
        'Designing layered floral pookkalam every morning',
        'Serving the grand vegetarian Onam Sadhya on banana leaves',
        'Watching traditional Vallam Kali boat races and Kaikottikali',
        'Wearing crisp ivory-and-gold kasavu sarees and mundus',
      ],
      accentColor: Color(0xFF6E5A14),
      icon: Icons.spa_rounded,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<FestivalModel> get _filteredFestivals {
    final query = _searchQuery.trim().toLowerCase();
    return _festivals.where((festival) {
      final matchesCategory =
          _selectedCategory == 'All' || festival.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          festival.name.toLowerCase().contains(query) ||
          festival.shortDescription.toLowerCase().contains(query) ||
          festival.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openDetail(FestivalModel festival) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FestivalDetailScreen(festival: festival),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final festivals = _filteredFestivals;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: const Text('Explore Festivals')),
      body: SafeArea(
        child: Column(
          children: [
            // Search & category filter header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    decoration: InputDecoration(
                      hintText: 'Search festivals, traditions...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              tooltip: 'Clear search',
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              icon: const Icon(Icons.close_rounded),
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((category) {
                        final selected = category == _selectedCategory;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            selectedColor: AppColors.maroon,
                            labelStyle: TextStyle(
                              color: selected
                                  ? AppColors.goldSoft
                                  : AppColors.textPrimaryLight,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) {
                              setState(() => _selectedCategory = category);
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            // Festival list
            Expanded(
              child: festivals.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.search_off_rounded,
                              size: 44,
                              color: AppColors.goldDark,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'No festivals found',
                              style: textTheme.titleMedium?.copyWith(
                                color: AppColors.maroon,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try another search term or category filter.',
                              style: textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: festivals.length,
                      itemBuilder: (context, index) {
                        final festival = festivals[index];
                        return _FestivalExploreCard(
                          festival: festival,
                          onTap: () => _openDetail(festival),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FestivalExploreCard extends StatelessWidget {
  const _FestivalExploreCard({required this.festival, required this.onTap});

  final FestivalModel festival;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Visual banner header
            Container(
              height: 112,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    festival.accentColor,
                    AppColors.maroon,
                    AppColors.maroonDark,
                  ],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -12,
                    bottom: -14,
                    child: Icon(
                      festival.icon,
                      size: 112,
                      color: AppColors.goldBright.withValues(alpha: 0.16),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.goldSoft,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            festival.category,
                            style: textTheme.labelSmall?.copyWith(
                              color: AppColors.maroonDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              festival.icon,
                              size: 20,
                              color: AppColors.goldBright,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                festival.name,
                                style: textTheme.headlineSmall?.copyWith(
                                  color: AppColors.goldSoft,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Card body
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          festival.month,
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.goldDark,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          festival.shortDescription,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.goldDark,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

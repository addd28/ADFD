import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/place.dart';
import '../services/place_service.dart';
import '../widgets/category_item.dart';
import '../widgets/destination_card.dart';
import '../widgets/home_bottom_nav_bar.dart';

/// Main home screen (`home_page`) displaying the greeting header, search input,
/// travel categories, and a scrollable Popular Destinations grid loaded from
/// the Spring Boot `getAllPlace` API.
class HomePage extends StatefulWidget {
  const HomePage({super.key, this.placeService});

  final PlaceService? placeService;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final PlaceService _placeService;
  late final bool _ownsService;
  final TextEditingController _searchController = TextEditingController();

  List<Place> _places = const [];
  bool _isLoading = true;
  String? _errorMessage;
  String _selectedCategory = 'All';
  String _searchQuery = '';
  int _selectedNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsService = widget.placeService == null;
    _placeService = widget.placeService ?? PlaceService();
    _loadPlaces();
  }

  @override
  void dispose() {
    _searchController.dispose();
    if (_ownsService) {
      _placeService.dispose();
    }
    super.dispose();
  }

  /// Fetches dynamic destination data from the `getAllPlace` API.
  Future<void> _loadPlaces() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final fetchedPlaces = await _placeService.getAllPlace();
      if (!mounted) {
        return;
      }
      setState(() {
        _places = fetchedPlaces;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = error.toString();
        _isLoading = false;
      });
    }
  }

  List<Place> get _filteredPlaces {
    final normalizedQuery = _searchQuery.trim().toLowerCase();
    return _places.where((place) {
      final matchesCategory =
          _selectedCategory == 'All' ||
          place.category.toLowerCase() == _selectedCategory.toLowerCase();
      final matchesSearch =
          normalizedQuery.isEmpty ||
          place.name.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _toggleFavorite(int placeId) {
    setState(() {
      _places = _places
          .map(
            (place) => place.id == placeId
                ? place.copyWith(isFavorite: !place.isFavorite)
                : place,
          )
          .toList();
    });
  }

  void _showPlaceDetails(Place place) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    place.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: AppColors.starGold,
                        size: 20,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        place.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Chip(
                label: Text(place.category),
                backgroundColor: AppColors.navActivePill,
                labelStyle: const TextStyle(
                  color: AppColors.primaryAccent,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide.none,
              ),
              if (place.description.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  place.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.45,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderWithSearch(context),
          const SizedBox(height: 18),
          _buildCategoryRow(),
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Popular Destinations',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          // Dedicated scrollable area for Popular Destinations.
          Expanded(child: _buildPopularDestinationsArea()),
        ],
      ),
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: _selectedNavIndex,
        onTap: (index) {
          setState(() {
            _selectedNavIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildHeaderWithSearch(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;

    return SizedBox(
      height: topInset + 168,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Purple curved gradient header.
          Container(
            height: topInset + 142,
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20, topInset + 18, 20, 28),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primaryStart, AppColors.primaryEnd],
              ),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(34)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hi Guy!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Where are you going next?',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          // Overlapping search bar.
          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 14,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search your destination',
                  hintStyle: const TextStyle(
                    color: AppColors.textHint,
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.textPrimary,
                    size: 22,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _searchQuery = '';
                            });
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          CategoryItem(
            label: 'Hotels',
            backgroundColor: AppColors.hotelTileBg,
            isSelected: _selectedCategory == 'Hotels',
            iconWidget: const Icon(
              Icons.apartment_rounded,
              color: AppColors.hotelIcon,
              size: 26,
            ),
            onTap: () => _selectCategory('Hotels'),
          ),
          const SizedBox(width: 16),
          CategoryItem(
            label: 'Flights',
            backgroundColor: AppColors.flightTileBg,
            isSelected: _selectedCategory == 'Flights',
            iconWidget: Transform.rotate(
              angle: math.pi / 4,
              child: const Icon(
                Icons.flight_rounded,
                color: AppColors.flightIcon,
                size: 26,
              ),
            ),
            onTap: () => _selectCategory('Flights'),
          ),
          const SizedBox(width: 16),
          CategoryItem(
            label: 'All',
            backgroundColor: AppColors.allTileBg,
            isSelected: _selectedCategory == 'All',
            iconWidget: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.apartment_rounded,
                  color: AppColors.allIcon,
                  size: 18,
                ),
                const SizedBox(width: 2),
                Transform.rotate(
                  angle: math.pi / 4,
                  child: const Icon(
                    Icons.flight_rounded,
                    color: AppColors.allIcon,
                    size: 17,
                  ),
                ),
              ],
            ),
            onTap: () => _selectCategory('All'),
          ),
        ],
      ),
    );
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  Widget _buildPopularDestinationsArea() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryAccent),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 44,
                color: AppColors.textSecondary,
              ),
              const SizedBox(height: 10),
              const Text(
                'Unable to load destinations',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                onPressed: _loadPlaces,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryAccent,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final places = _filteredPlaces;
    if (places.isEmpty) {
      return Center(
        child: Text(
          'No destinations found',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary.withValues(alpha: 0.9),
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.primaryAccent,
      onRefresh: _loadPlaces,
      child: GridView.builder(
        key: const Key('popular_destinations_grid'),
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: places.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.92,
        ),
        itemBuilder: (context, index) {
          final place = places[index];
          return DestinationCard(
            place: place,
            onToggleFavorite: () => _toggleFavorite(place.id),
            onTap: () => _showPlaceDetails(place),
          );
        },
      ),
    );
  }
}

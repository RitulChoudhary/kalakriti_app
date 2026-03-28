import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'dart:async';

class Product360View extends StatefulWidget {
  final List<String> imageUrls;
  final double height;

  const Product360View({
    super.key,
    required this.imageUrls,
    this.height = 400,
  });

  @override
  State<Product360View> createState() => _Product360ViewState();
}

class _Product360ViewState extends State<Product360View> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  Timer? _autoRotateTimer;
  late AnimationController _rotationController;
  bool _isAutoRotating = true;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    
    if (widget.imageUrls.length > 1) {
      _startAutoRotation();
    }
  }

  void _startAutoRotation() {
    _autoRotateTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_isAutoRotating && mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % widget.imageUrls.length;
        });
        _rotationController.forward(from: 0);
      }
    });
  }

  void _stopAutoRotation() {
    _autoRotateTimer?.cancel();
    setState(() => _isAutoRotating = false);
  }

  @override
  void dispose() {
    _autoRotateTimer?.cancel();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.imageUrls.isEmpty) {
      return _buildPlaceholder();
    }

    return GestureDetector(
      onTap: _stopAutoRotation,
      onHorizontalDragEnd: (details) {
        _stopAutoRotation();
        if (details.primaryVelocity! > 0) {
          setState(() {
            _currentIndex = (_currentIndex - 1) % widget.imageUrls.length;
            if (_currentIndex < 0) _currentIndex = widget.imageUrls.length - 1;
          });
        } else {
          setState(() {
            _currentIndex = (_currentIndex + 1) % widget.imageUrls.length;
          });
        }
      },
      child: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: CachedNetworkImage(
              key: ValueKey(_currentIndex),
              imageUrl: widget.imageUrls[_currentIndex],
              height: widget.height,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) => _buildShimmerPlaceholder(),
              errorWidget: (context, url, error) => _buildPlaceholder(),
            ),
          ),
          if (widget.imageUrls.length > 1)
            Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.imageUrls.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == index
                          ? Colors.white
                          : Colors.white.withOpacity(0.4),
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    _isAutoRotating ? Icons.rotate_right : Icons.touch_app,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '360° View',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerPlaceholder() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: widget.height,
        color: Colors.white,
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      height: widget.height,
      color: Colors.grey[200],
      child: const Center(
        child: Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
      ),
    );
  }
}

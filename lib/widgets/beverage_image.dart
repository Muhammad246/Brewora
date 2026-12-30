import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/constants/app_constants.dart';

/// Network beverage image loader with fallback and photographer attribution.
class BeverageImage extends StatelessWidget {
  final String? imageUrl;
  final String beverageName;
  final String? photographerName;
  final String? photographerProfileUrl;
  final double width;
  final double height;
  final double borderRadius;
  final bool showAttribution;

  const BeverageImage({
    super.key,
    required this.imageUrl,
    required this.beverageName,
    this.photographerName,
    this.photographerProfileUrl,
    this.width = 110.0,
    this.height = 110.0,
    this.borderRadius = AppConstants.borderRadiusMedium,
    this.showAttribution = false,
  });

  Future<void> _launchPhotographerUrl() async {
    if (photographerProfileUrl == null || photographerProfileUrl!.isEmpty) {
      return;
    }
    final Uri uri = Uri.parse(photographerProfileUrl!);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        color: AppConstants.cream,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _buildImage(),
            if (showAttribution && photographerName != null)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: GestureDetector(
                  onTap: _launchPhotographerUrl,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4.0,
                      vertical: 2.0,
                    ),
                    color: Colors.black.withValues(alpha: 0.6),
                    child: Text(
                      'Photo by $photographerName',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9.0,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _buildFallback();
    }

    return CachedNetworkImage(
      imageUrl: imageUrl!,
      fit: BoxFit.cover,
      width: width,
      height: height,
      placeholder: (context, url) => Container(
        color: AppConstants.cream,
        child: const Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppConstants.caramel),
            ),
          ),
        ),
      ),
      errorWidget: (context, url, error) => _buildFallback(),
    );
  }

  Widget _buildFallback() {
    return Container(
      color: AppConstants.cream,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.local_cafe_rounded,
            size: 38,
            color: AppConstants.caramel,
          ),
          const SizedBox(height: 4),
          Text(
            beverageName,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: AppConstants.mocha,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

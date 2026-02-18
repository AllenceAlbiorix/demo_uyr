import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:uyr_doctor/src/shared/object_box_service.dart';

import '../../../../main.dart';
import '../../../core/helper/helper.dart';

class CachedImageWidget extends StatefulWidget {
  final double? height;
  final double? width;
  final String? imageUrl;
  final double? radius;
  final bool forceRefresh;
  final BoxFit fit;

  const CachedImageWidget({
    Key? key,
    this.width,
    this.height,
    required this.imageUrl,
    this.radius,
    this.forceRefresh = false,
    this.fit = BoxFit.cover,
  }) : super(key: key);

  @override
  State<CachedImageWidget> createState() => _CachedImageWidgetState();
}

class _CachedImageWidgetState extends State<CachedImageWidget> {
  bool _cacheEvicted = false;

  @override
  void initState() {
    super.initState();
    _handleForceRefresh();
  }

  Future<void> _evictCache(String url) async {
    await CachedNetworkImage.evictFromCache(url);
    await DefaultCacheManager().removeFile(url);
  }

  void _handleForceRefresh() async {
    if (widget.forceRefresh &&
        !_cacheEvicted &&
        widget.imageUrl != null &&
        widget.imageUrl!.isNotEmpty) {
      _cacheEvicted = true;
      await _evictCache(widget.imageUrl!);
      setState(() {}); // rebuild once after clearing cache
    }
  }

  @override
  Widget build(BuildContext context) {
    final token = sl<ObjectBoxService>().getToken();

    return ClipRRect(
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(widget.radius ?? 0),
      child: Container(
        decoration: widget.radius == null
            ? null
            : BoxDecoration(
                borderRadius:
                    BorderRadius.all(Radius.circular(widget.radius ?? 0))),
        height: widget.height,
        width: widget.width,
        child: widget.imageUrl != null && widget.imageUrl!.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: widget.imageUrl!,
                cacheKey: widget.imageUrl!,
                // ✅ Stable cache key
                height: widget.height,
                width: widget.width,
                fit: widget.fit,
                httpHeaders: {
            "Authorization": "Bearer $token",
          },
          errorWidget: (context, url, error) => Image.asset(
            Helper.getImagePath("default.png"),
            fit: BoxFit.contain,
          ),
          progressIndicatorBuilder:
              (context, url, downloadProgress) => Center(
            child: CircularProgressIndicator(
              value: downloadProgress.progress,
              color: Colors.black,
            ),
          ),
        )
            : Image.asset(
          Helper.getImagePath("default.png"),
                height: widget.height,
                width: widget.width,
                fit: widget.fit,
              ),
      ),
    );
  }
}

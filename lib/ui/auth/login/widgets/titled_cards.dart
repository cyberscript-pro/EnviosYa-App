import 'package:cached_network_image/cached_network_image.dart';
import 'package:envios_online/utils/image_error_listener.dart';
import 'package:flutter/material.dart';

class TitledCards extends StatelessWidget {
  const TitledCards({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 300),
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              left: 0,
              child: _Card(
                tilt: -3.83 / 360,
                width: 200,
                height: 273,
                imageUrl: "https://rstr.in/google/tripedia/g2i0BsYPKW-",
              ),
            ),
            Positioned(
              right: 0,
              child: _Card(
                tilt: 3.46 / 360,
                width: 180,
                height: 230,
                imageUrl: "https://rstr.in/google/tripedia/980sqNgaDRK",
              ),
            ),
            _Card(
              tilt: 0,
              width: 225,
              height: 322,
              imageUrl: "https://rstr.in/google/tripedia/pHfPmf3o5NU",
              showTitle: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.tilt,
    required this.width,
    required this.height,
    required this.imageUrl,
    this.showTitle = false,
  });

  final double tilt;
  final double width;
  final double height;
  final String imageUrl;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: AlwaysStoppedAnimation(tilt),
      child: SizedBox(
        width: width,
        height: height,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            alignment: Alignment.center,
            children: [
              CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                color: showTitle ? Colors.black.withValues(alpha: 0.5) : null,
                colorBlendMode: showTitle ? BlendMode.darken : null,
                errorListener: imageErrorListener,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

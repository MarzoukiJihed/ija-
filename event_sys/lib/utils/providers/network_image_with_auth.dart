import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:async';
import 'package:flutter/painting.dart'; // Import for PaintingBinding and ImageCodec

class NetworkImageWithAuth extends ImageProvider<NetworkImageWithAuth> {
  final String imageUrl;
  final String jwtToken;

  NetworkImageWithAuth({required this.imageUrl, required this.jwtToken});

  @override
  Future<NetworkImageWithAuth> obtainKey(ImageConfiguration configuration) {
    return SynchronousFuture<NetworkImageWithAuth>(this);
  }

  @override
  ImageStreamCompleter loadImage(
      NetworkImageWithAuth key, ImageDecoderCallback decode) {
    final streamController = StreamController<ImageChunkEvent>();

    return MultiFrameImageStreamCompleter(
      codec: _loadAsync(key, streamController),
      scale: 1.0,
      chunkEvents: streamController.stream,
    );
  }

  Future<Codec> _loadAsync(
      NetworkImageWithAuth key, StreamController<ImageChunkEvent> stream) async {
    try {
      final response = await http.get(
        Uri.parse(imageUrl),
        headers: {
          HttpHeaders.authorizationHeader: "Bearer $jwtToken",
        },
      );

      if (response.statusCode == 200) {
        Uint8List bytes = response.bodyBytes;
        // Use the correct method from the 'dart:ui' package
        final codec = await instantiateImageCodec(bytes);
        return codec;
      } else {
        throw Exception("Failed to load image");
      }
    } catch (e) {
      throw Exception("Image load error: $e");
    } finally {
      stream.close();
    }
  }
}

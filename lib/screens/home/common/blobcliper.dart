import 'package:flutter/material.dart';
import 'dart:math' as math;

/// --- Organic Blob Clipper 1 (Rounded organic shape) ---
class BlobClipper1 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    
    // Start from top-left area
    path.moveTo(size.width * 0.3, size.height * 0.1);
    
    // Top curve
    path.cubicTo(
      size.width * 0.6, 0,
      size.width * 0.8, size.height * 0.15,
      size.width * 0.9, size.height * 0.35
    );
    
    // Right curve
    path.cubicTo(
      size.width * 1.0, size.height * 0.6,
      size.width * 0.85, size.height * 0.8,
      size.width * 0.7, size.height * 0.9
    );
    
    // Bottom curve
    path.cubicTo(
      size.width * 0.5, size.height * 1.0,
      size.width * 0.3, size.height * 0.85,
      size.width * 0.15, size.height * 0.7
    );
    
    // Left curve back to start
    path.cubicTo(
      0, size.height * 0.5,
      size.width * 0.1, size.height * 0.25,
      size.width * 0.3, size.height * 0.1
    );
    
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// --- Organic Blob Clipper 2 (Flowing teardrop-like shape) ---
class BlobClipper2 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    
    // Start from top
    path.moveTo(size.width * 0.5, size.height * 0.05);
    
    // Top-right curve
    path.cubicTo(
      size.width * 0.8, size.height * 0.1,
      size.width * 0.95, size.height * 0.4,
      size.width * 0.85, size.height * 0.65
    );
    
    // Right-bottom curve
    path.cubicTo(
      size.width * 0.75, size.height * 0.9,
      size.width * 0.45, size.height * 0.95,
      size.width * 0.25, size.height * 0.8
    );
    
    // Bottom-left curve
    path.cubicTo(
      size.width * 0.05, size.height * 0.65,
      size.width * 0.1, size.height * 0.4,
      size.width * 0.2, size.height * 0.2
    );
    
    // Left-top curve back to start
    path.cubicTo(
      size.width * 0.3, size.height * 0.08,
      size.width * 0.4, size.height * 0.02,
      size.width * 0.5, size.height * 0.05
    );
    
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// --- Organic Blob Clipper 3 (Asymmetric organic shape) ---
class BlobClipper3 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    
    // Start from left-top
    path.moveTo(size.width * 0.2, size.height * 0.2);
    
    // Top curve with slight bulge
    path.cubicTo(
      size.width * 0.4, 0,
      size.width * 0.7, size.height * 0.05,
      size.width * 0.85, size.height * 0.3
    );
    
    // Right curve with indent
    path.cubicTo(
      size.width * 0.95, size.height * 0.55,
      size.width * 0.8, size.height * 0.75,
      size.width * 0.6, size.height * 0.85
    );
    
    // Bottom curve
    path.cubicTo(
      size.width * 0.4, size.height * 0.95,
      size.width * 0.2, size.height * 0.9,
      size.width * 0.1, size.height * 0.7
    );
    
    // Left curve with bulge
    path.cubicTo(
      0, size.height * 0.5,
      size.width * 0.05, size.height * 0.3,
      size.width * 0.2, size.height * 0.2
    );
    
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// --- Organic Blob Clipper 4 (Rounded potato-like shape) ---
class BlobClipper4 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    
    // Start from top-center
    path.moveTo(size.width * 0.45, size.height * 0.08);
    
    // Top-right flowing curve
    path.cubicTo(
      size.width * 0.7, size.height * 0.02,
      size.width * 0.9, size.height * 0.25,
      size.width * 0.88, size.height * 0.5
    );
    
    // Right-bottom curve
    path.cubicTo(
      size.width * 0.86, size.height * 0.75,
      size.width * 0.65, size.height * 0.92,
      size.width * 0.4, size.height * 0.9
    );
    
    // Bottom-left curve
    path.cubicTo(
      size.width * 0.15, size.height * 0.88,
      size.width * 0.05, size.height * 0.65,
      size.width * 0.12, size.height * 0.4
    );
    
    // Left-top curve
    path.cubicTo(
      size.width * 0.18, size.height * 0.2,
      size.width * 0.25, size.height * 0.12,
      size.width * 0.45, size.height * 0.08
    );
    
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
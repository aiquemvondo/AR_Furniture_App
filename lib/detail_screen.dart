import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'furniture.dart';

class DetailScreen extends StatelessWidget {
  final Furniture item;
  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: ModelViewer(
        src: item.modelPath,
        iosSrc: item.iosPath,
        alt: '3D model of ${item.name}',
        ar: true,
        arModes: const ['scene-viewer', 'webxr', 'quick-look'],
        autoRotate: true,
        cameraControls: true,
        backgroundColor: const Color(0xFFEEEEEE),
        innerModelViewerHtml: '''
          <button slot="ar-button"
            style="position:absolute; top:16px; left:50%;
                   transform:translateX(-50%);
                   background:#6750A4; color:white; border:none;
                   border-radius:24px; padding:12px 24px;
                   font-size:16px;">
            View in your room
          </button>
        ''',
      ),
    );
  }
}
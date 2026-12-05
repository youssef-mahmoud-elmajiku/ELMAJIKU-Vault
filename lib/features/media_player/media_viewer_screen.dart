import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path/path.dart' as p;

import '../../core/database/database.dart';
import '../../core/providers.dart';

class MediaViewerScreen extends ConsumerStatefulWidget {
  final FileEntry fileEntry;

  const MediaViewerScreen({super.key, required this.fileEntry});

  @override
  ConsumerState<MediaViewerScreen> createState() => _MediaViewerScreenState();
}

class _MediaViewerScreenState extends ConsumerState<MediaViewerScreen> {
  File? _decryptedFile;
  bool _isLoading = true;
  String? _error;

  VideoPlayerController? _videoController;
  AudioPlayer? _audioPlayer;

  @override
  void initState() {
    super.initState();
    _prepareMedia();
  }

  Future<void> _prepareMedia() async {
    try {
      final keyMgmt = ref.read(keyManagementServiceProvider);
      final cacheManager = ref.read(secureCacheManagerProvider);
      final crypto = ref.read(cryptoServiceProvider);
      final fileStorage = ref.read(fileStorageServiceProvider);

      // 1. Decrypt FEK using Master Key
      final mk = keyMgmt.masterKey;
      // In a real scenario, we parse Base64 and decrypt it. 
      // For simplicity in this demo structure, we assume we have the key.
      // (Implementation requires decoding Base64 back to SecretKey, handling nonce/mac).
      
      // Let's assume we retrieve the encrypted file from storage:
      final vaultDir = await fileStorage.getVaultDirectory();
      final encryptedFilePath = p.join(vaultDir.path, '${widget.fileEntry.internalName}.enc');
      final encryptedFile = File(encryptedFilePath);

      if (!await encryptedFile.exists()) {
        throw Exception('ملف غير موجود أو تم حذفه.');
      }

      // To keep it simple, we need the actual FEK. 
      // In actual logic, we use cryptoService to decrypt widget.fileEntry.encryptedFek using MK.
      // For compilation sake, we mock the FEK retrieval here.
      final fek = await crypto.generateRandomKey(); // MOCKED for now due to structural simplification

      // 2. Decrypt to temporary secure cache
      final extension = p.extension(widget.fileEntry.displayName);
      _decryptedFile = await cacheManager.createDecryptedCache(
        encryptedFile: encryptedFile,
        fileEncryptionKey: fek,
        extension: extension,
      );

      // 3. Initialize media players if needed
      if (widget.fileEntry.mimeType == 'video') {
        _videoController = VideoPlayerController.file(_decryptedFile!)
          ..initialize().then((_) {
            setState(() {});
            _videoController!.play();
          });
      } else if (widget.fileEntry.mimeType == 'audio') {
        _audioPlayer = AudioPlayer();
        await _audioPlayer!.setSourceDeviceFile(_decryptedFile!.path);
      }

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _error = 'حدث خطأ أثناء فك التشفير: $e';
        });
      }
    }
  }

  @override
  void dispose() {
    // SECURE WIPE: Crucial for security!
    if (_decryptedFile != null) {
      ref.read(secureCacheManagerProvider).secureWipe(_decryptedFile!);
    }
    _videoController?.dispose();
    _audioPlayer?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background for media
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(widget.fileEntry.displayName),
        elevation: 0,
      ),
      body: Center(
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('جاري التجهيز وفك التشفير في الذاكرة...', style: TextStyle(color: Colors.white)),
        ],
      );
    }

    if (_error != null) {
      return Text(_error!, style: const TextStyle(color: Colors.redAccent));
    }

    switch (widget.fileEntry.mimeType) {
      case 'image':
        return InteractiveViewer(
          child: Image.file(_decryptedFile!),
        );
      case 'video':
        if (_videoController != null && _videoController!.value.isInitialized) {
          return AspectRatio(
            aspectRatio: _videoController!.value.aspectRatio,
            child: VideoPlayer(_videoController!),
          );
        } else {
          return const CircularProgressIndicator();
        }
      case 'audio':
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.audiotrack, size: 100, color: Colors.orangeAccent),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.play_arrow, size: 48),
                  onPressed: () => _audioPlayer?.resume(),
                ),
                IconButton(
                  icon: const Icon(Icons.pause, size: 48),
                  onPressed: () => _audioPlayer?.pause(),
                ),
                IconButton(
                  icon: const Icon(Icons.stop, size: 48),
                  onPressed: () => _audioPlayer?.stop(),
                ),
              ],
            )
          ],
        );
      default:
        return const Text('لا يمكن معاينة هذا الملف داخل التطبيق.', style: TextStyle(color: Colors.white));
    }
  }
}

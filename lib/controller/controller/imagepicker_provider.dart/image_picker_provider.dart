import 'dart:io';

import 'package:fintrack/core/utils/ui_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ImagePickerProvider extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  // Slot-based (keyed) images (ex: online payment: ortho/ca/prostho)
  final Map<String, File?> _slotImages = {};
  final Map<String, File?> _slotOriginalImages = {};
  final Map<String, bool> _slotIsCompressing = {};
  final Map<String, int> _slotCompressPercentage = {};
  String? _currentSlotKey;

  final List<File> _selectedImages = [];
  final List<File> _originalImages = [];
  bool _isCompressing = false;
  int _compressPercentage = 0;
  String? _currentlyCompressingFileName;
  int _currentlyCompressingIndex = 0;

  List<File> get selectedImages => _selectedImages;
  bool get isCompressing => _isCompressing;
  int get compressPercentage => _compressPercentage;
  String? get currentlyCompressingFileName => _currentlyCompressingFileName;
  int get currentlyCompressingIndex => _currentlyCompressingIndex;

  // ---- Slot-based API (for per-type/single-slot images) ----
  void setCurrentSlotKey(String key) {
    _currentSlotKey = key;
  }

  void clearCurrentSlotKey() {
    _currentSlotKey = null;
  }

  File? getSlotImage(String key) => _slotImages[key];
  File? getSlotOriginalImage(String key) => _slotOriginalImages[key];

  bool isCompressingForSlot(String key) => _slotIsCompressing[key] ?? false;
  int getSlotCompressPercentage(String key) =>
      _slotCompressPercentage[key] ?? 0;

  String getSlotShortFileName(String key) {
    final image = _slotImages[key];
    if (image == null) return '';
    final fileName = image.path.split('/').last;
    final nameWithoutExt = fileName.split('.').first;
    if (nameWithoutExt.length > 15) {
      return '${nameWithoutExt.substring(0, 12)}...jpg';
    }
    return fileName;
  }

  void removeSlotImage(String key) {
    _slotImages[key] = null;
    _slotOriginalImages[key] = null;
    _slotIsCompressing[key] = false;
    _slotCompressPercentage[key] = 0;
    notifyListeners();
  }

  void clearSlots(Iterable<String> keys) {
    for (final key in keys) {
      _slotImages[key] = null;
      _slotOriginalImages[key] = null;
      _slotIsCompressing[key] = false;
      _slotCompressPercentage[key] = 0;
    }
    notifyListeners();
  }

  //* For backward compatibility or single image use cases
  File? get singleImage =>
      _selectedImages.isNotEmpty ? _selectedImages.first : null;

  Future<void> pickFromCamera(
    BuildContext context, {
    bool allowMultiple = false,
    bool closeSheet = true,
  }) async {
    final status = await Permission.camera.request();
    if (!status.isGranted && !status.isLimited) {
      if (!context.mounted) return;
      if (status.isPermanentlyDenied) {
        UiUtils.showSnackBarMessage(
          context,
          'Camera permission is required. Please enable it in Settings.',
          isSuccess: false,
          actionLabel: 'Open Settings',
          onAction: () => openAppSettings(),
        );
      } else {
        UiUtils.showSnackBarMessage(
          context,
          'Camera permission is required to capture photo.',
          isSuccess: false,
        );
      }
      return;
    }
    if (closeSheet && Navigator.canPop(context)) {
      Navigator.pop(context);
    }
    if (!allowMultiple && _currentSlotKey != null) {
      await _processSlotImage(ImageSource.camera, _currentSlotKey!);
      _currentSlotKey = null;
      return;
    }
    await _processImage(ImageSource.camera, allowMultiple: allowMultiple);
  }

  Future<void> pickFromGallery(
    BuildContext context, {
    bool allowMultiple = false,
    bool closeSheet = true,
  }) async {
    if (closeSheet && Navigator.canPop(context)) {
      Navigator.pop(context);
    }
    if (!allowMultiple && _currentSlotKey != null) {
      await _processSlotImage(ImageSource.gallery, _currentSlotKey!);
      _currentSlotKey = null;
      return;
    }
    await _processImage(ImageSource.gallery, allowMultiple: allowMultiple);
  }

  Future<void> _processSlotImage(ImageSource source, String key) async {
    _slotIsCompressing[key] = true;
    _slotCompressPercentage[key] = 10;
    //notifyListeners();

    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        _slotOriginalImages[key] = File(pickedFile.path);
        _slotCompressPercentage[key] = 25;
        notifyListeners();

        final compressed = await _compressSlotImageProperly(
          _slotOriginalImages[key]!,
          key,
        );
        _slotImages[key] = compressed;
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }

    _slotIsCompressing[key] = false;
    notifyListeners();
  }

  Future<void> _processImage(
    ImageSource source, {
    bool allowMultiple = false,
  }) async {
    try {
      if (allowMultiple && source == ImageSource.gallery) {
        final List<XFile> pickedFiles = await _picker.pickMultiImage(
          maxWidth: 1920,
          maxHeight: 1920,
          imageQuality: 85,
        );
        if (pickedFiles.isNotEmpty) {
          _isCompressing = true;
          _compressPercentage = 10;
          notifyListeners();

          int startCount = _selectedImages.length;
          for (var i = 0; i < pickedFiles.length; i++) {
            _currentlyCompressingIndex = startCount + i + 1;
            _currentlyCompressingFileName = pickedFiles[i].name;
            _compressPercentage = ((i / pickedFiles.length) * 90 + 10).toInt();
            notifyListeners();

            File original = File(pickedFiles[i].path);
            _originalImages.add(original);
            File compressed = await _compressImageProperly(original);
            _selectedImages.add(compressed);
          }
        }
      } else {
        final XFile? pickedFile = await _picker.pickImage(
          source: source,
          maxWidth: 1920,
          maxHeight: 1920,
          imageQuality: 85,
        );
        if (pickedFile != null) {
          _isCompressing = true;
          _currentlyCompressingIndex = allowMultiple
              ? _selectedImages.length + 1
              : 1;
          _currentlyCompressingFileName = pickedFile.name;
          _compressPercentage = 10;
          notifyListeners();

          File original = File(pickedFile.path);
          if (!allowMultiple) {
            _selectedImages.clear();
            _originalImages.clear();
          }
          _originalImages.add(original);
          _compressPercentage = 50;
          notifyListeners();
          File compressed = await _compressImageProperly(original);
          _selectedImages.add(compressed);
        }
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }

    _isCompressing = false;
    _compressPercentage = 100;
    _currentlyCompressingFileName = null;
    _currentlyCompressingIndex = 0;
    notifyListeners();
  }

  Future<File> _compressImageProperly(File imageFile) async {
    try {
      final dir = await getTemporaryDirectory();
      final targetPath =
          '${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg';

      var result = await FlutterImageCompress.compressAndGetFile(
        imageFile.absolute.path,
        targetPath,
        quality: 60,
        minWidth: 1080,
        minHeight: 1080,
        format: CompressFormat.jpeg,
      );

      if (result != null) {
        File compressedFile = File(result.path);
        int compressedSize = await compressedFile.length();

        if (compressedSize > 1.5 * 1024 * 1024) {
          final targetPath2 =
              '${dir.path}/compressed2_${DateTime.now().millisecondsSinceEpoch}.jpg';
          var result2 = await FlutterImageCompress.compressAndGetFile(
            imageFile.absolute.path,
            targetPath2,
            quality: 40,
            minWidth: 800,
            minHeight: 800,
            format: CompressFormat.jpeg,
          );

          if (result2 != null) {
            try {
              await compressedFile.delete();
            } catch (_) {}
            compressedFile = File(result2.path);
          }
        }
        return compressedFile;
      }
      return imageFile;
    } catch (e) {
      debugPrint('Compression failed: $e');
      return imageFile;
    }
  }

  Future<File> _compressSlotImageProperly(File imageFile, String key) async {
    try {
      final dir = await getTemporaryDirectory();
      final safeKey = key.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
      final targetPath =
          '${dir.path}/compressed_${safeKey}_${DateTime.now().millisecondsSinceEpoch}.jpg';

      _slotCompressPercentage[key] = 40;
      notifyListeners();

      var result = await FlutterImageCompress.compressAndGetFile(
        imageFile.absolute.path,
        targetPath,
        quality: 60,
        minWidth: 1080,
        minHeight: 1080,
        format: CompressFormat.jpeg,
      );

      _slotCompressPercentage[key] = 70;
      notifyListeners();

      if (result != null) {
        File compressedFile = File(result.path);
        final compressedSize = await compressedFile.length();

        if (compressedSize > 1.5 * 1024 * 1024) {
          final targetPath2 =
              '${dir.path}/compressed2_${safeKey}_${DateTime.now().millisecondsSinceEpoch}.jpg';
          _slotCompressPercentage[key] = 85;
          notifyListeners();

          var result2 = await FlutterImageCompress.compressAndGetFile(
            imageFile.absolute.path,
            targetPath2,
            quality: 40,
            minWidth: 800,
            minHeight: 800,
            format: CompressFormat.jpeg,
          );

          if (result2 != null) {
            try {
              await compressedFile.delete();
            } catch (_) {}
            compressedFile = File(result2.path);
          }
        }

        _slotCompressPercentage[key] = 95;
        notifyListeners();
        return compressedFile;
      }

      return imageFile;
    } catch (e) {
      debugPrint('Compression failed: $e');
      return imageFile;
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < _selectedImages.length) {
      _selectedImages.removeAt(index);
      if (index < _originalImages.length) {
        _originalImages.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clearAllImages() {
    _selectedImages.clear();
    _originalImages.clear();
    _compressPercentage = 0;
    _isCompressing = false;
    notifyListeners();
  }

  String getDisplayFileName(int index) {
    if (index < 0 || index >= _selectedImages.length) return '';
    return "Image ${indexToWord(index + 1)}";
  }

  String indexToWord(int num) {
    const words = [
      'One',
      'Two',
      'Three',
      'Four',
      'Five',
      'Six',
      'Seven',
      'Eight',
      'Nine',
      'Ten',
      'Eleven',
      'Twelve',
      'Thirteen',
      'Fourteen',
      'Fifteen',
      'Sixteen',
      'Seventeen',
      'Eighteen',
      'Nineteen',
      'Twenty',
    ];
    if (num > 0 && num <= words.length) {
      return words[num - 1];
    }
    return num.toString();
  }
}

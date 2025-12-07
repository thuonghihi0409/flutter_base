import 'package:camera/camera.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

import '../core/style/app_colors_extension.dart';
import '../core/style/app_text_styles.dart';
import '../core/style/app_typography.dart';
import '../l10n/app_localizations.dart';
import 'custom_toast.dart';

enum FilePickerType { image, video, document, any }

enum FilePickerSource { camera, gallery, files }

class CommonFilePicker extends StatefulWidget {
  /// The button text
  final String? text;

  /// The file picker type
  final FilePickerType type;

  /// Whether the picker is enabled
  final bool enabled;

  /// The button width (null for auto width)
  final double? width;

  /// The button height (null for default height)
  final double? height;

  /// The onFileSelected callback
  final Function(List<PlatformFile> files)? onFileSelected;

  /// The onImageSelected callback (for camera/gallery)
  final Function(List<XFile> images)? onImageSelected;

  /// The button variant
  final FilePickerVariant variant;

  /// The button border radius
  final double? borderRadius;

  /// The button padding
  final EdgeInsetsGeometry? padding;

  /// Maximum number of files to select
  final int? maxFiles;

  /// Allowed file extensions (for document picker)
  final List<String>? allowedExtensions;

  /// Maximum file size in bytes
  final int? maxFileSize;

  const CommonFilePicker({
    super.key,
    this.text,
    this.type = FilePickerType.any,
    this.enabled = true,
    this.width,
    this.height,
    this.onFileSelected,
    this.onImageSelected,
    this.variant = FilePickerVariant.primary,
    this.borderRadius,
    this.padding,
    this.maxFiles,
    this.allowedExtensions,
    this.maxFileSize,
  });

  @override
  State<CommonFilePicker> createState() => _CommonFilePickerState();
}

class _CommonFilePickerState extends State<CommonFilePicker> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? double.infinity,
      child: _buildButton(),
    );
  }

  Widget _buildButton() {
    final buttonPadding = widget.padding ?? _getButtonPadding();
    final borderRadius = widget.borderRadius ?? 12;

    final colors = context.appColors;
    return SizedBox(
      width: double.infinity,
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: colors.textTertiary,
          strokeWidth: 1.0,
          radius: borderRadius,
        ),
        child: OutlinedButton(
          onPressed: widget.enabled && !_isLoading
              ? _showFilePickerOptions
              : null,
          style: ButtonStyle(
            minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
            backgroundColor: WidgetStateProperty.all(colors.inputBackground),
            foregroundColor: WidgetStateProperty.resolveWith((states) {
              final base = colors.onSurface;
              return states.contains(WidgetState.disabled)
                  ? colors.textDisabled
                  : base;
            }),
            overlayColor: WidgetStateProperty.all(
              colors.onSurface.withOpacity(0.08),
            ),
            side: WidgetStateProperty.all(BorderSide.none),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
            padding: WidgetStateProperty.all(buttonPadding),
            elevation: WidgetStateProperty.all(0),
          ),
          child: _isLoading ? _buildLoadingContent() : _buildButtonContent(),
        ),
      ),
    );
  }

  Widget _buildButtonContent() {
    final colors = context.appColors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.file_upload, size: 16, color: colors.textTertiary),
        const SizedBox(width: 8),
        Text(
          widget.text ?? AppLocalizations.of(context)!.uploadFile,
          style: AppTextStyles.bodyLarge.copyWith(color: colors.textTertiary),
        ),
      ],
    );
  }

  Widget _buildLoadingContent() {
    final colors = context.appColors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 16.0,
          height: 16.0,
          child: CircularProgressIndicator(
            strokeWidth: 2.0,
            valueColor: AlwaysStoppedAnimation<Color>(colors.onSurface),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          AppLocalizations.of(context)!.pending,
          style: AppTextStyles.bodyLarge.copyWith(color: colors.textSecondary),
        ),
      ],
    );
  }

  void _showFilePickerOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildFilePickerOptions(),
    );
  }

  Widget _buildFilePickerOptions() {
    final colors = context.appColors;
    return Container(
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: colors.divider,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Options
          _buildOption(
            icon: Icons.photo_library,
            title: AppLocalizations.of(context)!.photoLibrary,
            subtitle: AppLocalizations.of(context)!.selectFromLibrary,
            onTap: () => _pickFromGallery(),
          ),
          _buildOption(
            icon: Icons.camera_alt,
            title: AppLocalizations.of(context)!.takePhotoVideo,
            subtitle: AppLocalizations.of(context)!.takeNewPhotoVideo,
            onTap: () => _pickFromCamera(),
          ),
          _buildOption(
            icon: Icons.folder_open,
            title: AppLocalizations.of(context)!.selectFile,
            subtitle: AppLocalizations.of(context)!.selectFileFromDevice,
            onTap: () => _pickFiles(),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final colors = context.appColors;
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: colors.primary, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTypography.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: colors.textTertiary),
          ],
        ),
      ),
    );
  }

  Future<void> _pickFromGallery() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final ImagePicker picker = ImagePicker();
      final List<XFile> images = await picker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (images.isNotEmpty && widget.onImageSelected != null) {
        widget.onImageSelected!(images);
      }
    } catch (e) {
      if (mounted) {
        _showErrorToast(
          '${AppLocalizations.of(context)!.cannotSelectImageFromLibrary}: $e',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _pickFromCamera() async {
    if (!mounted) return;

    // Show camera with frame overlay directly
    // Permission will be handled by image_picker
    await _showCameraWithFrame();
  }

  Future<void> _showCameraWithFrame() async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _CameraFrameOverlay(
        onImageCaptured: (image) {
          Navigator.of(context).pop();
          if (widget.onImageSelected != null) {
            widget.onImageSelected!([image]);
          }
        },
        onCancel: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  Future<void> _pickFiles() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: _getFileType(),
        allowMultiple: widget.maxFiles != 1,
        allowedExtensions: widget.allowedExtensions,
      );

      if (result != null && result.files.isNotEmpty) {
        // Validate file sizes
        final validFiles = <PlatformFile>[];
        for (final file in result.files) {
          if (widget.maxFileSize != null && file.size > widget.maxFileSize!) {
            _showErrorToast(
              AppLocalizations.of(
                context,
              )!.fileTooLarge(file.name, _formatFileSize(widget.maxFileSize!)),
            );
            continue;
          }
          validFiles.add(file);
        }

        if (validFiles.isNotEmpty && widget.onFileSelected != null) {
          widget.onFileSelected!(validFiles);
        }
      }
    } catch (e) {
      if (mounted) {
        _showErrorToast(
          '${AppLocalizations.of(context)!.cannotSelectFile}: $e',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  FileType _getFileType() {
    switch (widget.type) {
      case FilePickerType.image:
        return FileType.image;
      case FilePickerType.video:
        return FileType.video;
      case FilePickerType.document:
        return FileType.custom;
      case FilePickerType.any:
        return FileType.any;
    }
  }

  void _showErrorToast(String message) {
    CustomToast.showError(context, message);
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  EdgeInsetsGeometry _getButtonPadding() {
    return const EdgeInsets.symmetric(horizontal: 24, vertical: 16);
  }

  // Removed variants: using unified styling to match CommonTextField
}

enum FilePickerVariant { primary, secondary, danger }

class FilePickerColors {
  final Color background;
  final Color foreground;
  final Color border;

  const FilePickerColors({
    required this.background,
    required this.foreground,
    required this.border,
  });
}

/// Predefined file picker variants for common use cases
class CommonFilePickerVariants {
  /// Upload button for images
  static Widget imageUpload({
    required BuildContext context,
    required Function(List<XFile> images) onImageSelected,
    bool enabled = true,
    double? width,
    int? maxFiles,
  }) {
    return CommonFilePicker(
      text: AppLocalizations.of(context)!.uploadImage,
      type: FilePickerType.image,
      enabled: enabled,
      width: width,
      onImageSelected: onImageSelected,
      maxFiles: maxFiles,
    );
  }

  /// Upload button for documents
  static Widget documentUpload({
    required BuildContext context,
    required Function(List<PlatformFile> files) onFileSelected,
    bool enabled = true,
    double? width,
    List<String>? allowedExtensions,
    int? maxFileSize,
  }) {
    return CommonFilePicker(
      text: AppLocalizations.of(context)!.uploadDocument,
      type: FilePickerType.document,
      enabled: enabled,
      width: width,
      onFileSelected: onFileSelected,
      allowedExtensions: allowedExtensions,
      maxFileSize: maxFileSize,
    );
  }

  /// Upload button for any file type
  static Widget anyFileUpload({
    required BuildContext context,
    required Function(List<PlatformFile> files) onFileSelected,
    bool enabled = true,
    double? width,
    int? maxFiles,
  }) {
    return CommonFilePicker(
      text: AppLocalizations.of(context)!.uploadFile,
      type: FilePickerType.any,
      enabled: enabled,
      width: width,
      onFileSelected: onFileSelected,
      maxFiles: maxFiles,
    );
  }

  /// Upload button for expense receipts
  static Widget expenseReceiptUpload({
    required BuildContext context,
    required Function(List<XFile> images) onImageSelected,
    bool enabled = true,
    double? width,
  }) {
    return CommonFilePicker(
      text: AppLocalizations.of(context)!.uploadReceipt,
      type: FilePickerType.image,
      enabled: enabled,
      width: width,
      onImageSelected: onImageSelected,
      variant: FilePickerVariant.primary,
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double radius;

  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path();
    const dashWidth = 6.0;
    const dashSpace = 4.0;

    // Create rounded rectangle path
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );

    // Create dashed path
    final metrics = Path()..addRRect(rect);
    final pathMetrics = metrics.computeMetrics();

    for (final pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final extractPath = pathMetric.extractPath(
          distance,
          distance + dashWidth,
        );
        path.addPath(extractPath, Offset.zero);
        distance += dashWidth + dashSpace;
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CameraFrameOverlay extends StatefulWidget {
  final Function(XFile) onImageCaptured;
  final VoidCallback onCancel;

  const _CameraFrameOverlay({
    required this.onImageCaptured,
    required this.onCancel,
  });

  @override
  State<_CameraFrameOverlay> createState() => _CameraFrameOverlayState();
}

class _CameraFrameOverlayState extends State<_CameraFrameOverlay> {
  final ImagePicker _picker = ImagePicker();
  bool _isCapturing = false;
  bool _isInitialized = false;
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      // Get available cameras
      _cameras = await availableCameras();

      if (_cameras == null || _cameras!.isEmpty) {
        if (mounted) {
          setState(() {
            _isInitialized = false;
          });
        }
        return;
      }

      // Use rear camera for document scanning
      final rearCamera = _cameras!.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras!.first,
      );

      // Initialize camera controller
      _cameraController = CameraController(
        rearCamera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();

      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isInitialized = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Camera preview
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black,
            child: _isInitialized && _cameraController != null
                ? _buildCameraPreview()
                : _buildCameraPlaceholder(),
          ),

          // Frame overlay for document alignment
          _buildDocumentFrame(),

          // Instructions
          Positioned(
            top: 60,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    AppLocalizations.of(context)!.alignDocument,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.documentInstructions,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          // Bottom controls
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Cancel button
                GestureDetector(
                  onTap: widget.onCancel,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),

                // Capture button
                GestureDetector(
                  onTap: _isCapturing ? null : _captureImage,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _isCapturing ? Colors.grey : Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: _isCapturing
                        ? const Center(
                            child: SizedBox(
                              width: 30,
                              height: 30,
                              child: CircularProgressIndicator(
                                strokeWidth: 3,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.black,
                                ),
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.camera_alt,
                            color: Colors.black,
                            size: 40,
                          ),
                  ),
                ),

                // Gallery button
                GestureDetector(
                  onTap: _pickFromGallery,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.photo_library,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentFrame() {
    return Center(
      child: Container(
        width: 300,
        height: 200,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            // Corner indicators
            ..._buildCornerIndicators(),
            // Center crosshair
            Center(
              child: Container(
                width: 2,
                height: 2,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCornerIndicators() {
    return [
      // Top-left corner
      Positioned(
        top: -2,
        left: -2,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 3),
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(8)),
          ),
        ),
      ),
      // Top-right corner
      Positioned(
        top: -2,
        right: -2,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 3),
            borderRadius: const BorderRadius.only(topRight: Radius.circular(8)),
          ),
        ),
      ),
      // Bottom-left corner
      Positioned(
        bottom: -2,
        left: -2,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 3),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(8),
            ),
          ),
        ),
      ),
      // Bottom-right corner
      Positioned(
        bottom: -2,
        right: -2,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 3),
            borderRadius: const BorderRadius.only(
              bottomRight: Radius.circular(8),
            ),
          ),
        ),
      ),
    ];
  }

  Future<void> _captureImage() async {
    if (_isCapturing ||
        _cameraController == null ||
        !_cameraController!.value.isInitialized) {
      return;
    }

    setState(() {
      _isCapturing = true;
    });

    try {
      // Capture image using camera controller
      final XFile image = await _cameraController!.takePicture();

      // Success - close overlay and return image
      widget.onImageCaptured(image);
    } catch (e) {
      if (mounted) {
        String errorMessage = AppLocalizations.of(context)!.cannotTakePhoto;
        if (e.toString().contains('permission')) {
          errorMessage = AppLocalizations.of(
            context,
          )!.pleaseGrantCameraPermission;
        } else if (e.toString().contains('camera')) {
          errorMessage = AppLocalizations.of(context)!.cannotAccessCamera;
        } else if (e.toString().contains('No camera found')) {
          errorMessage = AppLocalizations.of(context)!.noCameraFound;
        }

        CustomToast.showError(context, errorMessage);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCapturing = false;
        });
      }
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        widget.onImageCaptured(image);
      }
    } catch (e) {
      if (mounted) {
        CustomToast.showError(
          context,
          '${AppLocalizations.of(context)!.cannotSelectImage}: $e',
        );
      }
    }
  }

  Widget _buildCameraPreview() {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return _buildCameraPlaceholder();
    }

    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Real camera preview with proper aspect ratio
          Positioned.fill(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _cameraController!.value.previewSize!.height,
                height: _cameraController!.value.previewSize!.width,
                child: CameraPreview(_cameraController!),
              ),
            ),
          ),
          // Overlay instructions with detection status
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                AppLocalizations.of(context)!.alignDocumentInFrame,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraPlaceholder() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.initializingCamera,
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:io';
import 'package:farmdoctor/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class LeafScanScreen extends StatefulWidget {
  const LeafScanScreen({Key? key}) : super(key: key);

  @override
  State<LeafScanScreen> createState() => _LeafScanScreenState();
}

class _LeafScanScreenState extends State<LeafScanScreen> {
  File? _capturedImage;
  bool _isScanning = false;
  bool _isAnalyzing = false;
  double _analysisProgress = 0.0;
  String _diseaseResult = '';
  double _confidenceScore = 0.0;
  final ImagePicker _picker = ImagePicker();
  List<ScanHistory> _scanHistory = [];

  @override
  void initState() {
    super.initState();
    _loadScanHistory();
  }

  Future<void> _loadScanHistory() async {
    // Mock history data
    await Future.delayed(Duration(milliseconds: 500));
    setState(() {
      _scanHistory = [
        ScanHistory(
          diseaseName: 'Tomato Late Blight',
          confidence: 0.92,
          date: DateTime.now().subtract(Duration(days: 1)),
        ),
        ScanHistory(
          diseaseName: 'Tomato Healthy',
          confidence: 0.95,
          date: DateTime.now().subtract(Duration(days: 2)),
        ),
        ScanHistory(
          diseaseName: 'Tomato Early Blight',
          confidence: 0.78,
          date: DateTime.now().subtract(Duration(days: 3)),
        ),
      ];
    });
  }

  Future<void> _captureLeafImage() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 90,
        maxWidth: 1200,
        maxHeight: 1200,
      );

      if (picked != null) {
        setState(() {
          _capturedImage = File(picked.path);
          _diseaseResult = '';
          _isScanning = true;
        });
        _startAnalysis();
      }
    } catch (e) {
      print('Camera error: $e');
      _showErrorSnackBar('Failed to capture image. Please try again.');
    }
  }

  Future<void> _pickLeafFromGallery() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
        maxWidth: 1200,
        maxHeight: 1200,
      );

      if (picked != null) {
        setState(() {
          _capturedImage = File(picked.path);
          _diseaseResult = '';
          _isScanning = true;
        });
        _startAnalysis();
      }
    } catch (e) {
      print('Gallery error: $e');
      _showErrorSnackBar('Failed to select image. Please try again.');
    }
  }

  void _startAnalysis() async {
    setState(() {
      _isAnalyzing = true;
      _analysisProgress = 0.0;
    });

    // Simulate analysis progress
    for (int i = 0; i <= 10; i++) {
      await Future.delayed(Duration(milliseconds: 200));
      setState(() {
        _analysisProgress = i / 10;
      });
    }

    // Mock analysis result (Replace with your ML model)
    await Future.delayed(Duration(seconds: 1));
    
    setState(() {
      _isAnalyzing = false;
      _diseaseResult = 'Tomato Late Blight';
      _confidenceScore = 0.92;
      
      // Add to history
      _scanHistory.insert(0, ScanHistory(
        diseaseName: _diseaseResult,
        confidence: _confidenceScore,
        date: DateTime.now(),
      ));
    });
    
    _showResultSnackBar('Analysis complete! Disease detected.');
  }

  void _retakePhoto() {
    setState(() {
      _capturedImage = null;
      _diseaseResult = '';
      _isScanning = false;
      _isAnalyzing = false;
    });
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _showResultSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _showScanTips() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'How to Get Best Results',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            SizedBox(height: 20),
            _buildTipItem(
              icon: Icons.light_mode,
              title: 'Good Lighting',
              description: 'Use natural daylight, avoid shadows',
              color: AppColors.accent,
            ),
            _buildTipItem(
              icon: Icons.center_focus_strong,
              title: 'Focus Properly',
              description: 'Keep camera steady, focus on leaf',
              color: AppColors.secondary,
            ),
            _buildTipItem(
              icon: Icons.crop,
              title: 'Fill the Frame',
              description: 'Single leaf should fill 70% of frame',
              color: AppColors.diseaseModerate,
            ),
            _buildTipItem(
              icon: Icons.contrast,
              title: 'Contrast Background',
              description: 'Use plain background for better detection',
              color: AppColors.diseaseCritical,
            ),
            SizedBox(height: 30),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Got it! Start Scanning',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTipItem({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        description,
        style: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 13,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.accent),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Leaf Scanner',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.help_outline, color: AppColors.accent),
            onPressed: _showScanTips,
          ),
        ],
      ),
      body: SafeArea(  // Added SafeArea to prevent overflow
        child: Column(
          children: [
            // Scanner Section - Made scrollable
            Expanded(
              child: SingleChildScrollView(  // Added SingleChildScrollView
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Scanner Frame
                    Container(
                      height: 300,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 15,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          // Captured Image or Placeholder
                          if (_capturedImage != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.file(
                                _capturedImage!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                            )
                          else
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryLight,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.accent.withOpacity(0.2),
                                        blurRadius: 15,
                                        spreadRadius: 3,
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.eco,
                                    size: 50,
                                    color: AppColors.accent,
                                  ),
                                ),
                                SizedBox(height: 20),
                                Text(
                                  'Ready to Scan',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Capture a clear image of plant leaf',
                                  style: TextStyle(
                                    color: AppColors.textSecondary.withOpacity(0.7),
                                  ),
                                ),
                              ],
                            ),

                          // Scanner Overlay
                          if (_isScanning)
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (_isAnalyzing)
                                      _buildAnalyzingOverlay()
                                    else
                                      _buildReadyToScanOverlay(),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(height: 30),

                    // Action Buttons
                    if (_capturedImage == null || !_isScanning)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildActionButton(
                            icon: Icons.camera_alt,
                            label: 'Camera',
                            color: AppColors.accent,
                            onTap: _captureLeafImage,
                          ),
                          SizedBox(width: 16),
                          _buildActionButton(
                            icon: Icons.photo_library,
                            label: 'Gallery',
                            color: AppColors.secondary,
                            onTap: _pickLeafFromGallery,
                          ),
                        ],
                      ),

                    if (_capturedImage != null && !_isAnalyzing)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildActionButton(
                            icon: Icons.refresh,
                            label: 'Retake',
                            color: AppColors.diseaseModerate,
                            onTap: _retakePhoto,
                          ),
                          SizedBox(width: 16),
                          _buildActionButton(
                            icon: Icons.search,
                            label: 'Analyze',
                            color: AppColors.accent,
                            onTap: _startAnalysis,
                          ),
                        ],
                      ),

                    SizedBox(height: 20),

                    // Results Section
                    if (_diseaseResult.isNotEmpty)
                      _buildResultCard(),
                      
                    SizedBox(height: 20), // Added extra spacing
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(  // Changed to Expanded for equal width
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.2),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 24),
              SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnalyzingOverlay() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: _analysisProgress,
                  strokeWidth: 4,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
                  backgroundColor: Colors.white.withOpacity(0.3),
                ),
                Icon(
                  Icons.search,
                  size: 30,
                  color: Colors.white,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Analyzing Leaf...',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Detecting diseases in leaf patterns',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
          SizedBox(height: 16),
          LinearProgressIndicator(
            value: _analysisProgress,
            backgroundColor: Colors.white.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
          ),
          SizedBox(height: 8),
          Text(
            '${(_analysisProgress * 100).toInt()}%',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadyToScanOverlay() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Icon(
                Icons.check,
                size: 50,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Leaf Captured!',
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Ready for disease analysis',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard() {
    Color severityColor = _getSeverityColor(_confidenceScore);
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Analysis Result',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: severityColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: severityColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      '${(_confidenceScore * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: severityColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            _diseaseResult,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: severityColor,
            ),
          ),
          SizedBox(height: 8),
          LinearProgressIndicator(
            value: _confidenceScore,
            backgroundColor: AppColors.primaryLight,
            valueColor: AlwaysStoppedAnimation<Color>(severityColor),  // Fixed typo
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Show treatment
                    _showTreatmentDialog();
                  },
                  icon: Icon(Icons.medical_services, size: 20),
                  label: Text('Treatment'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: severityColor,
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Save result
                    _saveResult();
                  },
                  icon: Icon(Icons.save, size: 20),
                  label: Text('Save'),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: severityColor),
                    foregroundColor: severityColor,
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showTreatmentDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Treatment for $_diseaseResult'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Recommended Treatments:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              _buildTreatmentStep('1. Remove affected leaves immediately'),
              _buildTreatmentStep('2. Apply copper-based fungicide spray'),
              _buildTreatmentStep('3. Improve air circulation around plants'),
              _buildTreatmentStep('4. Avoid overhead watering'),
              _buildTreatmentStep('5. Rotate crops next season'),
              SizedBox(height: 12),
              Text(
                'Note: Consult local agricultural expert for specific recommendations.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildTreatmentStep(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, size: 16, color: AppColors.success),
          SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  void _saveResult() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Scan result saved to history'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  Color _getSeverityColor(double confidence) {
    if (confidence >= 0.8) return AppColors.diseaseHealthy;
    if (confidence >= 0.6) return AppColors.diseaseModerate;
    return AppColors.diseaseCritical;
  }
}

class ScanHistory {
  final String diseaseName;
  final double confidence;
  final DateTime date;

  ScanHistory({
    required this.diseaseName,
    required this.confidence,
    required this.date,
  });
}
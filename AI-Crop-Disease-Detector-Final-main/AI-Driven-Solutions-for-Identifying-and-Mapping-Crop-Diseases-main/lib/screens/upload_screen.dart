import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../models/disease_report_model.dart';
import '../config/api_config.dart';

String formatPredictionName(String rawName) {
  String cleanedName = rawName.replaceAll('__', ' ');
  cleanedName = cleanedName.replaceAll('_', ' ');
  return cleanedName.split(' ').map((word) {
    if (word.isEmpty) return '';
    return word[0].toUpperCase() + word.substring(1).toLowerCase();
  }).join(' ');
}

String extractCropName(String rawName, String unknownLabel) {
  if (rawName.contains('__')) {
    String crop = rawName.split('__')[0];
    return crop.replaceAll('_', ' ');
  }
  return unknownLabel;
}

String getSeverity(String rawDiseaseName) {
  final name = rawDiseaseName.toLowerCase();
  if (name.contains('healthy')) return 'Low';
  if (name.contains('miner') ||
      name.contains('grasshoper') ||
      name.contains('beetle') ||
      name.contains('septoria') ||
      name.contains('brown_spot')) {
    return 'Moderate';
  }
  return 'High';
}

class SelectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const SelectionCard({required this.icon, required this.title, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            children: [
              Icon(icon, size: 50, color: Theme.of(context).primaryColor),
              const SizedBox(height: 10),
              Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class ImagePreviewWidget extends StatelessWidget {
  final XFile selectedXFile;
  const ImagePreviewWidget({required this.selectedXFile, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: double.infinity,
      child: kIsWeb
          ? Image.network(selectedXFile.path, fit: BoxFit.cover)
          : Image.file(File(selectedXFile.path), fit: BoxFit.cover),
    );
  }
}

class PredictionCard extends StatelessWidget {
  final XFile selectedXFile;
  final String prediction;
  final double confidence;
  final String treatment;
  final String cropName;
  final VoidCallback onAnalyzeAnother;
  final VoidCallback onGenerateReport;
  final String Function(String) t;

  const PredictionCard({
    required this.selectedXFile,
    required this.prediction,
    required this.confidence,
    required this.treatment,
    required this.cropName,
    required this.onAnalyzeAnother,
    required this.onGenerateReport,
    required this.t,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          elevation: 5,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: ImagePreviewWidget(selectedXFile: selectedXFile),
        ),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        t('diagnosisComplete'),
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Chip(label: Text(cropName), backgroundColor: Colors.green[100]),
                    ),
                  ],
                ),
                const Divider(height: 20),
                Text(
                  '${t('diseaseLabel')}: ${formatPredictionName(prediction)}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.redAccent),
                ),
                const SizedBox(height: 10),
                Text(
                  '${t('confidenceLabel')}: ${confidence.toStringAsFixed(2)}%',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Divider(height: 30),
                Text(t('treatmentLabel'), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green[700])),
                Text(treatment, style: const TextStyle(fontSize: 16, height: 1.4)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 30),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onGenerateReport,
                icon: const Icon(Icons.file_download),
                label: Text(t('reportBtn')),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onAnalyzeAnother,
                icon: const Icon(Icons.refresh),
                label: Text(t('analyzeAnother')),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  XFile? _selectedXFile;
  bool _isAnalyzing = false;
  String? prediction;
  double? confidence;
  String? treatment;
  String? cropName;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final XFile? img = await _picker.pickImage(source: source);
    if (img != null) {
      setState(() {
        _selectedXFile = img;
        prediction = null;
      });
    }
  }

  Future<void> analyzeImage() async {
    if (_selectedXFile == null) return;
    final appProvider = context.read<AppProvider>();
    final t = appProvider.translate;

    setState(() {
      _isAnalyzing = true;
      prediction = null;
    });

    final uri = Uri.parse(ApiConfig.predictUrl);
    try {
      var request = http.MultipartRequest("POST", uri);
      if (kIsWeb) {
        final bytes = await _selectedXFile!.readAsBytes();
        var filename = _selectedXFile!.name;
        if (!filename.contains('.')) {
          filename = '$filename.jpg';
        }
        request.files.add(http.MultipartFile.fromBytes(
          "file",
          bytes,
          filename: filename,
        ));
      } else {
        request.files.add(await http.MultipartFile.fromPath("file", _selectedXFile!.path));
      }
      final response = await request.send().timeout(const Duration(seconds: 90));
      if (response.statusCode == 200) {
        final data = jsonDecode(await response.stream.bytesToString());
        final pred = data["prediction"];
        final conf = data["confidence"].toDouble();

        if (conf < 45.0) {
          _showErrorDialog(
            appProvider.translateWithParams('uncertainResult', {'confidence': conf.toStringAsFixed(1)}),
          );
          setState(() => _isAnalyzing = false);
          return;
        }

        final treat = appProvider.getTreatment(pred);
        final crop = extractCropName(pred, t('unknownCrop'));
        final sev = getSeverity(pred);

        final report = DiseaseReport(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          diseaseName: formatPredictionName(pred),
          confidencePercentage: conf,
          detectedAt: DateTime.now(),
          imagePath: _selectedXFile!.path,
          severity: sev,
          cropName: crop,
          treatmentRecommendation: treat,
        );

        await appProvider.addReport(report);

        setState(() {
          prediction = pred;
          confidence = conf;
          treatment = treat;
          cropName = crop;
        });
      } else {
        final body = await response.stream.bytesToString();
        String message = appProvider.translateWithParams('serverError', {'code': '${response.statusCode}'});
        try {
          final data = jsonDecode(body);
          if (data is Map && data['detail'] != null) {
            message = '$message\n${data['detail']}';
          }
        } catch (_) {}
        _showErrorDialog(message);
      }
    } catch (e) {
      _showErrorDialog(
        '${appProvider.translateWithParams('networkError', {'details': '$e'})}\n\nAPI: ${ApiConfig.predictUrl}',
      );
    } finally {
      setState(() => _isAnalyzing = false);
    }
  }

  void _showErrorDialog(String message) {
    final t = context.read<AppProvider>().translate;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(t('error')),
        content: Text(message),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(t('ok')))],
      ),
    );
  }

  void resetState() {
    setState(() {
      prediction = null;
      confidence = null;
      treatment = null;
      cropName = null;
      _selectedXFile = null;
    });
  }

  Future<void> generateReport() async {
    if (prediction == null || confidence == null || treatment == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.read<AppProvider>().translate('reportGenerated'))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = context.watch<AppProvider>();
    final t = appProvider.translate;
    final hasResult = prediction != null;
    final hasImage = _selectedXFile != null;

    return Scaffold(
      appBar: AppBar(title: Text(t('identifyCropDisease'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (!hasImage && !hasResult) ...[
              Text(t('uploadForDiagnosis'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: SelectionCard(icon: Icons.camera_alt, title: t('camera'), onTap: () => pickImage(ImageSource.camera))),
                  const SizedBox(width: 16),
                  Expanded(child: SelectionCard(icon: Icons.photo_library, title: t('gallery'), onTap: () => pickImage(ImageSource.gallery))),
                ],
              ),
            ],
            if (hasImage && !hasResult && !_isAnalyzing) ...[
              Card(elevation: 5, child: ImagePreviewWidget(selectedXFile: _selectedXFile!)),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: analyzeImage,
                icon: const Icon(Icons.search),
                label: Text(t('analyzeImage')),
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
              ),
              TextButton(
                onPressed: () => setState(() => _selectedXFile = null),
                child: Text(t('chooseAnother')),
              ),
            ],
            if (_isAnalyzing) const Center(child: CircularProgressIndicator()),
            if (hasResult)
              PredictionCard(
                selectedXFile: _selectedXFile!,
                prediction: prediction!,
                confidence: confidence!,
                treatment: treatment!,
                cropName: cropName ?? t('unknownCrop'),
                onAnalyzeAnother: resetState,
                onGenerateReport: generateReport,
                t: t,
              ),
          ],
        ),
      ),
    );
  }
}

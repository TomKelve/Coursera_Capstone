import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/analyze_response.dart';
import '../services/api_service.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ImagePicker _picker = ImagePicker();
  final ApiService _apiService = ApiService();

  File? _photoFile;
  File? _videoFile;
  bool _isLoading = false;

  Future<void> _capturePhoto() async {
    final picked = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (picked != null) {
      setState(() {
        _photoFile = File(picked.path);
        _videoFile = null;
      });
    }
  }

  Future<void> _recordVideo() async {
    final picked = await _picker.pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(seconds: 3),
    );
    if (picked != null) {
      setState(() {
        _videoFile = File(picked.path);
        _photoFile = null;
      });
    }
  }

  Future<void> _analyze() async {
    if (_videoFile == null && _photoFile == null) {
      _showSnack('Capture uma foto ou vídeo primeiro.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      late AnalyzeResponse response;

      if (_videoFile != null) {
        response = await _apiService.analyzeVideo(_videoFile!);
      } else {
        response = await _apiService.analyzeImage(_photoFile!);
      }

      if (!mounted) return;

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ResultScreen(response: response),
        ),
      );
    } catch (e) {
      _showSnack('Erro ao analisar: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('CalorieBR AI'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Capture sua refeição',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Tire uma foto ou grave um vídeo de até 3 segundos. Em seguida, envie para análise e veja o resumo nutricional.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : _capturePhoto,
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Tirar Foto'),
                ),
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : _recordVideo,
                  icon: const Icon(Icons.videocam),
                  label: const Text('Gravar Vídeo (3s)'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildPreviewCard(theme),
            const Spacer(),
            FilledButton.icon(
              onPressed: _isLoading ? null : _analyze,
              icon: _isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.cloud_upload),
              label: const Text('Analisar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewCard(ThemeData theme) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pré-visualização',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),

            if (_photoFile != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  _photoFile!,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
            else
              _buildPlaceholder('Nenhuma foto selecionada'),

            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(Icons.videocam, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _videoFile != null
                        ? 'Vídeo pronto para upload'
                        : 'Nenhum vídeo gravado',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder(String text) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(color: Colors.grey.shade600),
        ),
      ),
    );
  }
}

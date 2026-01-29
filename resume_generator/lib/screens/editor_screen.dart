import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';
import '../widgets/resume_form.dart';
import '../widgets/resume_preview.dart';
import '../services/pdf_service.dart';

class EditorScreen extends StatelessWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Generator'),
        actions: [
          ElevatedButton.icon(
            onPressed: () {
              final provider = Provider.of<ResumeProvider>(context, listen: false);
              PdfService.generateAndDownload(provider.data);
            },
            icon: const Icon(Icons.download),
            label: const Text('Export PDF'),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Row(
        children: [
          // Left side: Form
          const Expanded(
            flex: 1,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.0),
              child: ResumeForm(),
            ),
          ),
          
          // Partition
          const VerticalDivider(width: 1),

          // Right side: Preview
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.grey[200],
              child: const ResumePreview(),
            ),
          ),
        ],
      ),
    );
  }
}

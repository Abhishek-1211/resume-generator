import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';
import '../templates/minimalist_template.dart';
import '../templates/professional_template.dart';
import '../templates/modern_template.dart';

class ResumePreview extends StatelessWidget {
  const ResumePreview({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ResumeProvider>(context);
    final data = provider.data;

    return Center(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: ToggleButtons(
              isSelected: [
                data.templateId == 'minimalist',
                data.templateId == 'professional',
                data.templateId == 'modern',
              ],
              onPressed: (idx) {
                if (idx == 0) provider.changeTemplate('minimalist');
                if (idx == 1) provider.changeTemplate('professional');
                if (idx == 2) provider.changeTemplate('modern');
              },
              children: const [
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Minimalist')),
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Professional')),
                Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Modern')),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 210 / 297, // A4 ratio
                  child: Container(
                    margin: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: _buildTemplate(data),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplate(data) {
    switch (data.templateId) {
      case 'professional':
        return ProfessionalTemplate(data: data);
      case 'modern':
        return ModernTemplate(data: data);
      case 'minimalist':
      default:
        return MinimalistTemplate(data: data);
    }
  }
}

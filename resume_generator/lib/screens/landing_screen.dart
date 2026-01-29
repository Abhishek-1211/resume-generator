import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';
import 'editor_screen.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ResumeProvider>(context, listen: false);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue[900]!, Colors.blue[600]!],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Build Your Professional Resume',
                style: TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Select a template to get started',
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTemplateCard(context, provider, 'minimalist', 'Minimalist', 'Clean & Classic'),
                  const SizedBox(width: 30),
                  _buildTemplateCard(context, provider, 'professional', 'Professional', 'Two-Column Layout'),
                  const SizedBox(width: 30),
                  _buildTemplateCard(context, provider, 'modern', 'Modern', 'Sleek & Bold'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTemplateCard(BuildContext context, ResumeProvider provider, String id, String name, String desc) {
    return InkWell(
      onTap: () {
        provider.changeTemplate(id);
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EditorScreen()));
      },
      child: Container(
        width: 250,
        height: 350,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                ),
                child: Icon(Icons.description, size: 100, color: Colors.blue[300]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text(desc, style: TextStyle(color: Colors.grey[600])),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      provider.changeTemplate(id);
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EditorScreen()));
                    },
                    child: const Text('Select Template'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

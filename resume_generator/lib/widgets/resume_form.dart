import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/resume_provider.dart';
import 'package:image_picker/image_picker.dart';

class ResumeForm extends StatelessWidget {
  const ResumeForm({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ResumeProvider>(context);
    final data = provider.data;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Customization'),
        const SizedBox(height: 16),
        const Text('Accent Color', style: TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          children: [
            _colorButton(provider, 0xFF2196F3, Colors.blue),
            _colorButton(provider, 0xFF4CAF50, Colors.green),
            _colorButton(provider, 0xFFFF9800, Colors.orange),
            _colorButton(provider, 0xFFE91E63, Colors.pink),
            _colorButton(provider, 0xFF333333, Colors.black87),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                value: data.fontSize,
                decoration: const InputDecoration(labelText: 'Font Size', border: OutlineInputBorder()),
                items: ['small', 'medium', 'large'].map((s) => DropdownMenuItem(value: s, child: Text(s.toUpperCase()))).toList(),
                onChanged: (v) => provider.changeFontSize(v!),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              children: [
                const Text('Show Summary'),
                Switch(value: data.showSummary, onChanged: (v) => provider.toggleSection('summary', v)),
              ],
            ),
          ],
        ),

        const Divider(height: 48),
        _buildSectionHeader('Personal Details'),
        const SizedBox(height: 16),
        Row(
          children: [
            GestureDetector(
              onTap: () async {
                final ImagePicker picker = ImagePicker();
                final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                if (image != null) {
                  final bytes = await image.readAsBytes();
                  provider.updatePersonal(profileImage: bytes);
                }
              },
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                  image: data.profileImage != null
                      ? DecorationImage(image: MemoryImage(data.profileImage!), fit: BoxFit.cover)
                      : null,
                ),
                child: data.profileImage == null
                    ? const Icon(Icons.add_a_photo, color: Colors.grey)
                    : null,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextField(
                decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
                onChanged: (v) => provider.updatePersonal(name: v),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                onChanged: (v) => provider.updatePersonal(email: v),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                decoration: const InputDecoration(labelText: 'Phone', border: OutlineInputBorder()),
                onChanged: (v) => provider.updatePersonal(phone: v),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: const InputDecoration(labelText: 'Location', border: OutlineInputBorder()),
          onChanged: (v) => provider.updatePersonal(location: v),
        ),
        const SizedBox(height: 12),
        if (data.showSummary)
          TextField(
            decoration: const InputDecoration(labelText: 'Summary (200 chars max)', border: OutlineInputBorder()),
            maxLength: 200,
            maxLines: 3,
            onChanged: (v) => provider.updatePersonal(summary: v),
          ),
        
        const Divider(height: 48),
        _buildSectionHeader('Work Experience'),
        ...data.experience.asMap().entries.map((entry) {
          int idx = entry.key;
          var exp = entry.value;
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(labelText: 'Job Title'),
                          onChanged: (v) => provider.updateExperience(idx, title: v),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => provider.removeExperience(idx),
                      ),
                    ],
                  ),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Company'),
                    onChanged: (v) => provider.updateExperience(idx, company: v),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(labelText: 'Start Date'),
                          onChanged: (v) => provider.updateExperience(idx, start: v),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(labelText: 'End Date'),
                          onChanged: (v) => provider.updateExperience(idx, end: v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Key Responsibilities', style: TextStyle(fontWeight: FontWeight.bold)),
                  ...exp.bulletPoints.asMap().entries.map((bEntry) {
                    return Row(
                      children: [
                        const Text('• '),
                        Expanded(
                          child: TextField(
                            decoration: const InputDecoration(hintText: 'Add achievements...', border: InputBorder.none),
                            onChanged: (v) => provider.updateBulletPoint(idx, bEntry.key, v),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 16),
                          onPressed: () => provider.removeBulletPoint(idx, bEntry.key),
                        ),
                      ],
                    );
                  }).toList(),
                  TextButton.icon(
                    onPressed: () => provider.addBulletPoint(idx),
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Add Bullet Point'),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
        ElevatedButton.icon(
          onPressed: () => provider.addExperience(),
          icon: const Icon(Icons.add),
          label: const Text('Add Experience'),
        ),

        const Divider(height: 48),
        _buildSectionHeader('Education'),
        ...data.education.asMap().entries.map((entry) {
          int idx = entry.key;
          return Card(
             margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                    Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(labelText: 'Degree'),
                          onChanged: (v) => provider.updateEducation(idx, degree: v),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => provider.removeEducation(idx),
                      ),
                    ],
                  ),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Institution'),
                    onChanged: (v) => provider.updateEducation(idx, inst: v),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
         ElevatedButton.icon(
          onPressed: () => provider.addEducation(),
          icon: const Icon(Icons.add),
          label: const Text('Add Education'),
        ),

        const Divider(height: 48),
        _buildSectionHeader('Skills'),
        _buildSkillCategory(provider, 'technical', 'Technical Skills', data.technicalSkills),
        _buildSkillCategory(provider, 'soft', 'Soft Skills', data.softSkills),
        _buildSkillCategory(provider, 'tools', 'Tools', data.tools),

        const Divider(height: 48),
        _buildSectionHeader('Projects'),
        ...data.projects.asMap().entries.map((entry) {
          int idx = entry.key;
          var proj = entry.value;
          return Card(
             margin: const EdgeInsets.only(bottom: 16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                    Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(labelText: 'Project Name'),
                          onChanged: (v) => provider.updateProject(idx, name: v),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => provider.removeProject(idx),
                      ),
                    ],
                  ),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Technologies'),
                    onChanged: (v) => provider.updateProject(idx, tech: v),
                  ),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Description'),
                    maxLines: 2,
                    onChanged: (v) => provider.updateProject(idx, desc: v),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
         ElevatedButton.icon(
          onPressed: () => provider.addProject(),
          icon: const Icon(Icons.add),
          label: const Text('Add Project'),
        ),

        const SizedBox(height: 100), // Bottom padding for FAB-like area
      ],
    );
  }

  Widget _buildSkillCategory(ResumeProvider provider, String category, String title, List<String> skills) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        Wrap(
          spacing: 8,
          children: [
            ...skills.asMap().entries.map((e) => Chip(
              label: SizedBox(
                width: 80,
                child: TextField(
                  decoration: const InputDecoration(border: InputBorder.none, hintText: 'Skill'),
                  onChanged: (v) => provider.updateSkill(category, e.key, v),
                ),
              ),
              onDeleted: () => provider.removeSkill(category, e.key),
            )),
            ActionChip(
              label: const Icon(Icons.add, size: 18),
              onPressed: () => provider.addSkill(category),
            ),
          ],
        ),
      ],
    );
  }

  Widget _colorButton(ResumeProvider provider, int colorValue, Color color) {
    bool isSelected = provider.data.accentColor == colorValue;
    return GestureDetector(
      onTap: () => provider.changeColor(colorValue),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
          boxShadow: isSelected ? [BoxShadow(color: Colors.black26, blurRadius: 4)] : null,
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}

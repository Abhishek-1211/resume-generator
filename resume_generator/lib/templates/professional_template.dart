import 'package:flutter/material.dart';
import '../models/resume_data.dart';

class ProfessionalTemplate extends StatelessWidget {
  final ResumeData data;
  final bool isPreview;

  const ProfessionalTemplate({super.key, required this.data, this.isPreview = true});

  @override
  Widget build(BuildContext context) {
    double scale = isPreview ? 0.8 : 1.0;
    
    // Font size mapping
    double baseSize = 11.0;
    if (data.fontSize == 'small') baseSize = 9.0;
    if (data.fontSize == 'large') baseSize = 13.0;
    double infoSize = baseSize * 0.9;
    
    return Column(
      children: [
        // Header
        Container(
          padding: EdgeInsets.all(30 * scale),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey[300]!, width: 1)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.name.toUpperCase(),
                      style: TextStyle(
                        fontSize: 28 * scale,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: Color(data.accentColor),
                      ),
                    ),
                    if (data.experience.isNotEmpty)
                      Text(
                        data.experience.first.jobTitle.toUpperCase(),
                        style: TextStyle(
                          fontSize: 12 * scale,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[600],
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _contactItem(Icons.email, data.email, scale, infoSize),
                    _contactItem(Icons.phone, data.phone, scale, infoSize),
                    _contactItem(Icons.location_on, data.location, scale, infoSize),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        // Body
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sidebar
              Container(
                width: 180 * scale,
                color: Colors.grey[50],
                padding: EdgeInsets.all(20 * scale),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (data.profileImage != null)
                      Padding(
                        padding: EdgeInsets.only(bottom: 20 * scale),
                        child: Center(
                          child: CircleAvatar(
                            radius: 50 * scale,
                            backgroundImage: MemoryImage(data.profileImage!),
                          ),
                        ),
                      ),
                    if (data.technicalSkills.isNotEmpty) ...[
                      _sidebarHeader('SKILLS', scale),
                      ...data.technicalSkills.map((s) => _bulletItem(s, scale, infoSize)),
                      SizedBox(height: 25 * scale),
                    ],
                    if (data.education.isNotEmpty) ...[
                      _sidebarHeader('EDUCATION', scale),
                      ...data.education.map((edu) => Padding(
                        padding: EdgeInsets.only(bottom: 12 * scale),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(edu.degree, style: TextStyle(fontWeight: FontWeight.bold, fontSize: infoSize * scale)),
                            Text(edu.institution, style: TextStyle(fontSize: (infoSize - 1) * scale)),
                          ],
                        ),
                      )),
                    ],
                  ],
                ),
              ),
              // Main Content
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(25 * scale),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (data.showSummary && data.summary.isNotEmpty) ...[
                        _sectionHeader('PROFILE', scale),
                        Text(data.summary, style: TextStyle(fontSize: baseSize * scale, height: 1.5)),
                        SizedBox(height: 25 * scale),
                      ],
                      if (data.experience.isNotEmpty) ...[
                        _sectionHeader('EMPLOYMENT HISTORY', scale),
                        ...data.experience.map((exp) => _experienceItem(exp, scale, baseSize)),
                        SizedBox(height: 25 * scale),
                      ],
                       if (data.showProjects && data.projects.isNotEmpty) ...[
                        _sectionHeader('PROJECTS', scale),
                        ...data.projects.map((proj) => _projectItem(proj, scale, baseSize)),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _contactItem(IconData icon, String text, double scale, double fontSize) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: 4 * scale),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, style: TextStyle(fontSize: fontSize * scale)),
          SizedBox(width: 8 * scale),
          Icon(icon, size: (fontSize + 2) * scale, color: Colors.grey[600]),
        ],
      ),
    );
  }

  Widget _sidebarHeader(String title, double scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11 * scale, letterSpacing: 1.2)),
        Divider(color: Colors.grey[400]),
        SizedBox(height: 8 * scale),
      ],
    );
  }

  Widget _sectionHeader(String title, double scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13 * scale, letterSpacing: 1.2)),
        Divider(color: Colors.black, thickness: 1),
        SizedBox(height: 10 * scale),
      ],
    );
  }

  Widget _bulletItem(String text, double scale, double fontSize) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4 * scale),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(fontSize: fontSize * scale)),
          Expanded(child: Text(text, style: TextStyle(fontSize: fontSize * scale))),
        ],
      ),
    );
  }

  Widget _experienceItem(dynamic exp, double scale, double baseSize) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${exp.jobTitle}, ${exp.company}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: (baseSize + 1) * scale)),
              Text('${exp.startDate} — ${exp.endDate}', style: TextStyle(fontSize: (baseSize - 2) * scale, color: Colors.grey[700])),
            ],
          ),
          Text(exp.location, style: TextStyle(fontSize: (baseSize - 2) * scale, fontStyle: FontStyle.italic)),
          SizedBox(height: 5 * scale),
          ...exp.bulletPoints.map((bp) => Padding(
            padding: EdgeInsets.only(left: 8 * scale, bottom: 2 * scale),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: TextStyle(fontSize: baseSize * scale)),
                Expanded(child: Text(bp, style: TextStyle(fontSize: baseSize * scale))),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _projectItem(dynamic proj, double scale, double baseSize) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(proj.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: (baseSize + 1) * scale)),
          Text(proj.technologies, style: TextStyle(fontSize: (baseSize - 1) * scale, fontStyle: FontStyle.italic, color: Colors.grey[700])),
          Text(proj.description, style: TextStyle(fontSize: baseSize * scale)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/resume_data.dart';

class ModernTemplate extends StatelessWidget {
  final ResumeData data;
  final bool isPreview;

  const ModernTemplate({super.key, required this.data, this.isPreview = true});

  @override
  Widget build(BuildContext context) {
    double scale = isPreview ? 0.8 : 1.0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Bold Header
        Container(
          width: double.infinity,
          color: Color(data.accentColor),
          padding: EdgeInsets.all(30 * scale),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.name.toUpperCase(),
                style: TextStyle(
                  fontSize: 36 * scale,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 5 * scale),
              Text(
                '${data.email} | ${data.phone} | ${data.location}',
                style: TextStyle(fontSize: 11 * scale, color: Colors.white.withOpacity(0.9)),
              ),
            ],
          ),
        ),
        
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(30 * scale),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main Content
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (data.showSummary) ...[
                        _buildHeader('PROFILE', scale, data.accentColor),
                        Text(data.summary, style: TextStyle(fontSize: 11 * scale, height: 1.6)),
                        SizedBox(height: 25 * scale),
                      ],
                      _buildHeader('EXPERIENCE', scale, data.accentColor),
                      ...data.experience.map((exp) => Padding(
                        padding: EdgeInsets.only(bottom: 15 * scale),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(exp.jobTitle, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13 * scale)),
                            Text('${exp.company} | ${exp.startDate} - ${exp.endDate}', 
                              style: TextStyle(fontSize: 11 * scale, color: Colors.grey[700])),
                            ...exp.bulletPoints.map((bp) => Padding(
                              padding: EdgeInsets.only(left: 8 * scale, top: 2 * scale),
                              child: Text('• $bp', style: TextStyle(fontSize: 10 * scale)),
                            )),
                          ],
                        ),
                      )),
                    ],
                  ),
                ),
                SizedBox(width: 30 * scale),
                // Sidebar Content
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader('EDUCATION', scale, data.accentColor),
                      ...data.education.map((edu) => Padding(
                        padding: EdgeInsets.only(bottom: 10 * scale),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(edu.degree, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11 * scale)),
                            Text(edu.institution, style: TextStyle(fontSize: 10 * scale)),
                          ],
                        ),
                      )),
                      SizedBox(height: 25 * scale),
                      _buildHeader('SKILLS', scale, data.accentColor),
                      Wrap(
                        spacing: 5,
                        runSpacing: 5,
                        children: data.technicalSkills.map((s) => Container(
                          padding: EdgeInsets.symmetric(horizontal: 8 * scale, vertical: 4 * scale),
                          decoration: BoxDecoration(
                            color: Color(data.accentColor).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(s, style: TextStyle(fontSize: 10 * scale, fontWeight: FontWeight.bold)),
                        )).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(String title, double scale, int color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14 * scale,
            fontWeight: FontWeight.bold,
            color: Color(color),
            letterSpacing: 1.5,
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 4 * scale, bottom: 12 * scale),
          height: 2 * scale,
          width: 30 * scale,
          color: Color(color),
        ),
      ],
    );
  }
}

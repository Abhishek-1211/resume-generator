import 'package:flutter/material.dart';
import '../models/resume_data.dart';

class MinimalistTemplate extends StatelessWidget {
  final ResumeData data;
  final bool isPreview;

  const MinimalistTemplate({super.key, required this.data, this.isPreview = true});

  @override
  Widget build(BuildContext context) {
    double scale = isPreview ? 0.8 : 1.0;
    
    return Padding(
      padding: EdgeInsets.all(32.0 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              children: [
                Text(
                  data.name.toUpperCase(),
                  style: TextStyle(
                    fontSize: 28 * scale,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: Color(data.accentColor),
                  ),
                ),
                Text(
                  '${data.email} • ${data.phone} • ${data.location}',
                  style: TextStyle(fontSize: 10 * scale, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          SizedBox(height: 30 * scale),
          if (data.showSummary && data.summary.isNotEmpty) ...[
            _sectionHeader('OBJECTIVE', scale),
            Text(data.summary, style: TextStyle(fontSize: 11 * scale, height: 1.5)),
            SizedBox(height: 20 * scale),
          ],
          if (data.experience.isNotEmpty) ...[
            _sectionHeader('PROFESSIONAL EXPERIENCE', scale),
            ...data.experience.map((exp) => Padding(
              padding: EdgeInsets.only(bottom: 15 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(exp.jobTitle.toUpperCase(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12 * scale)),
                      Text('${exp.startDate} - ${exp.endDate}', style: TextStyle(fontSize: 10 * scale)),
                    ],
                  ),
                  Text(exp.company, style: TextStyle(fontStyle: FontStyle.italic, fontSize: 11 * scale)),
                  SizedBox(height: 4 * scale),
                  ...exp.bulletPoints.map((bp) => Padding(
                    padding: EdgeInsets.only(left: 12 * scale, bottom: 2 * scale),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('• ', style: TextStyle(fontSize: 10 * scale)),
                        Expanded(child: Text(bp, style: TextStyle(fontSize: 10 * scale))),
                      ],
                    ),
                  )),
                ],
              ),
            )),
          ],
          if (data.education.isNotEmpty) ...[
            _sectionHeader('EDUCATION', scale),
            ...data.education.map((edu) => Padding(
              padding: EdgeInsets.only(bottom: 10 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(edu.degree, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12 * scale)),
                  Text(edu.institution, style: TextStyle(fontSize: 11 * scale)),
                ],
              ),
            )),
          ],
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, double scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 13 * scale,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        Divider(thickness: 1, color: Colors.black, height: 10 * scale),
        SizedBox(height: 8 * scale),
      ],
    );
  }
}

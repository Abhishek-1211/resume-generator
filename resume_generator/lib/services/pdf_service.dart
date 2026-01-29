import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/resume_data.dart';

class PdfService {
  static Future<void> generateAndDownload(ResumeData data) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (pw.Context context) {
          switch (data.templateId) {
            case 'professional':
              return _buildProfessional(data);
            case 'modern':
              return _buildModern(data);
            case 'minimalist':
            default:
              return _buildMinimalist(data);
          }
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: '${data.name}_Resume.pdf',
    );
  }

  static pw.Widget _buildMinimalist(ResumeData data) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(40),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Center(
            child: pw.Column(
              children: [
                pw.Text(
                  data.name.toUpperCase(),
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromInt(data.accentColor),
                  ),
                ),
                pw.Text(
                  '${data.email} | ${data.phone} | ${data.location}',
                  style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey600),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 30),
          if (data.showSummary && data.summary.isNotEmpty) ...[
            _pwSectionHeader('OBJECTIVE', data.accentColor),
            pw.Text(data.summary, style: const pw.TextStyle(fontSize: 11)),
            pw.SizedBox(height: 20),
          ],
          if (data.experience.isNotEmpty) ...[
            _pwSectionHeader('EXPERIENCE', data.accentColor),
            ...data.experience.map((exp) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 12),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(exp.jobTitle.toUpperCase(), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12)),
                      pw.Text('${exp.startDate} - ${exp.endDate}', style: const pw.TextStyle(fontSize: 10)),
                    ],
                  ),
                  pw.Text(exp.company, style: pw.TextStyle(fontStyle: pw.FontStyle.italic, fontSize: 11)),
                ],
              ),
            )),
          ],
          if (data.education.isNotEmpty) ...[
            _pwSectionHeader('EDUCATION', data.accentColor),
            ...data.education.map((edu) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 10),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(edu.degree, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11)),
                  pw.Text(edu.institution, style: const pw.TextStyle(fontSize: 10)),
                ],
              ),
            )),
          ],
        ],
      ),
    );
  }

  static pw.Widget _buildProfessional(ResumeData data) {
    return pw.Column(
      children: [
        // Header
        pw.Container(
          padding: const pw.EdgeInsets.all(30),
          decoration: const pw.BoxDecoration(
            border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey300, width: 1)),
          ),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      data.name.toUpperCase(),
                      style: pw.TextStyle(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColor.fromInt(data.accentColor),
                      ),
                    ),
                    if (data.experience.isNotEmpty)
                      pw.Text(
                        data.experience.first.jobTitle.toUpperCase(),
                        style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                  ],
                ),
              ),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text(data.email, style: const pw.TextStyle(fontSize: 9)),
                    pw.Text(data.phone, style: const pw.TextStyle(fontSize: 9)),
                    pw.Text(data.location, style: const pw.TextStyle(fontSize: 9)),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Body
        pw.Expanded(
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Sidebar
              pw.Container(
                width: 180,
                color: PdfColors.grey50,
                padding: const pw.EdgeInsets.all(20),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    if (data.profileImage != null)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 15),
                        child: pw.Center(
                          child: pw.ClipOval(
                            child: pw.Image(pw.MemoryImage(data.profileImage!), width: 80, height: 80, fit: pw.BoxFit.cover),
                          ),
                        ),
                      ),
                     if (data.technicalSkills.isNotEmpty) ...[
                      pw.Text('SKILLS', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11)),
                      pw.Divider(color: PdfColors.grey400),
                      ...data.technicalSkills.map((s) => pw.Text('• $s', style: const pw.TextStyle(fontSize: 9))),
                      pw.SizedBox(height: 20),
                    ],
                    if (data.education.isNotEmpty) ...[
                      pw.Text('EDUCATION', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11)),
                      pw.Divider(color: PdfColors.grey400),
                      ...data.education.map((edu) => pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 8),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(edu.degree, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
                            pw.Text(edu.institution, style: const pw.TextStyle(fontSize: 9)),
                          ],
                        ),
                      )),
                    ],
                  ],
                ),
              ),
              // Main Content
              pw.Expanded(
                child: pw.Padding(
                  padding: const pw.EdgeInsets.all(25),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (data.showSummary && data.summary.isNotEmpty) ...[
                        pw.Text('PROFILE', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12)),
                        pw.Divider(color: PdfColors.black),
                        pw.Text(data.summary, style: const pw.TextStyle(fontSize: 10)),
                        pw.SizedBox(height: 20),
                      ],
                      pw.Text('EXPERIENCE', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12)),
                      pw.Divider(color: PdfColors.black),
                      ...data.experience.map((exp) => pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 12),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [
                                pw.Text('${exp.jobTitle}, ${exp.company}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
                                pw.Text('${exp.startDate} - ${exp.endDate}', style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700)),
                              ],
                            ),
                            pw.SizedBox(height: 4),
                            ...exp.bulletPoints.map((bp) => pw.Padding(
                              padding: const pw.EdgeInsets.only(left: 8, bottom: 2),
                              child: pw.Row(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text('• ', style: const pw.TextStyle(fontSize: 9)),
                                  pw.Expanded(child: pw.Text(bp, style: const pw.TextStyle(fontSize: 9))),
                                ],
                              ),
                            )),
                          ],
                        ),
                      )),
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

  static pw.Widget _buildModern(ResumeData data) {
     return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          width: double.infinity,
          color: PdfColor.fromInt(data.accentColor),
          padding: const pw.EdgeInsets.all(30),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(data.name.toUpperCase(), style: pw.TextStyle(fontSize: 30, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
              pw.Text('${data.email} | ${data.phone} | ${data.location}', style: const pw.TextStyle(fontSize: 10, color: PdfColors.white)),
            ],
          ),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.all(30),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              if (data.showSummary) ...[
                pw.Text('PROFILE', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 13, color: PdfColor.fromInt(data.accentColor))),
                pw.Divider(color: PdfColor.fromInt(data.accentColor)),
                pw.Text(data.summary, style: const pw.TextStyle(fontSize: 10)),
                pw.SizedBox(height: 20),
              ],
               pw.Text('EXPERIENCE', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 13, color: PdfColor.fromInt(data.accentColor))),
                pw.Divider(color: PdfColor.fromInt(data.accentColor)),
                ...data.experience.map((exp) => pw.Padding(
                  padding: const pw.EdgeInsets.only(bottom: 12),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(exp.jobTitle, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11)),
                      pw.Text('${exp.company} | ${exp.startDate} - ${exp.endDate}', style: const pw.TextStyle(fontSize: 9)),
                    ],
                  ),
                )),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _pwSectionHeader(String title, int color) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12, letterSpacing: 1.2)),
        pw.Divider(color: PdfColors.black, thickness: 1),
        pw.SizedBox(height: 5),
      ],
    );
  }
}

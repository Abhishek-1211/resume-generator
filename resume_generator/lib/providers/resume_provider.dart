import 'package:flutter/material.dart';
import '../models/resume_data.dart';
import 'dart:typed_data';

class ResumeProvider with ChangeNotifier {
  ResumeData _data = ResumeData();

  ResumeData get data => _data;

  // Personal Info
  void updatePersonal({
    String? name,
    String? email,
    String? phone,
    String? location,
    String? linkedin,
    String? portfolio,
    String? summary,
    Uint8List? profileImage,
  }) {
    if (name != null) _data.name = name;
    if (email != null) _data.email = email;
    if (phone != null) _data.phone = phone;
    if (location != null) _data.location = location;
    if (linkedin != null) _data.linkedin = linkedin;
    if (portfolio != null) _data.portfolio = portfolio;
    if (summary != null) _data.summary = summary;
    if (profileImage != null) _data.profileImage = profileImage;
    notifyListeners();
  }

  // Work Experience
  void addExperience() {
    _data.experience.add(WorkExperience());
    notifyListeners();
  }

  void updateExperience(int index, {
    String? title,
    String? company,
    String? start,
    String? end,
    String? loc,
  }) {
    if (title != null) _data.experience[index].jobTitle = title;
    if (company != null) _data.experience[index].company = company;
    if (start != null) _data.experience[index].startDate = start;
    if (end != null) _data.experience[index].endDate = end;
    if (loc != null) _data.experience[index].location = loc;
    notifyListeners();
  }

  void removeExperience(int index) {
    _data.experience.removeAt(index);
    notifyListeners();
  }

  void addBulletPoint(int expIndex) {
    _data.experience[expIndex].bulletPoints.add('');
    notifyListeners();
  }

  void updateBulletPoint(int expIndex, int bulletIndex, String value) {
    _data.experience[expIndex].bulletPoints[bulletIndex] = value;
    notifyListeners();
  }

  void removeBulletPoint(int expIndex, int bulletIndex) {
    _data.experience[expIndex].bulletPoints.removeAt(bulletIndex);
    notifyListeners();
  }

  // Education
  void addEducation() {
    _data.education.add(Education());
    notifyListeners();
  }

  void updateEducation(int index, {
    String? degree,
    String? inst,
    String? dates,
    String? gpa,
  }) {
    if (degree != null) _data.education[index].degree = degree;
    if (inst != null) _data.education[index].institution = inst;
    if (dates != null) _data.education[index].dates = dates;
    if (gpa != null) _data.education[index].gpa = gpa;
    notifyListeners();
  }

  void removeEducation(int index) {
    _data.education.removeAt(index);
    notifyListeners();
  }

  // Skills
  void addSkill(String category) {
    if (category == 'technical') _data.technicalSkills.add('');
    if (category == 'soft') _data.softSkills.add('');
    if (category == 'tools') _data.tools.add('');
    notifyListeners();
  }

  void updateSkill(String category, int index, String value) {
    if (category == 'technical') _data.technicalSkills[index] = value;
    if (category == 'soft') _data.softSkills[index] = value;
    if (category == 'tools') _data.tools[index] = value;
    notifyListeners();
  }

  void removeSkill(String category, int index) {
    if (category == 'technical') _data.technicalSkills.removeAt(index);
    if (category == 'soft') _data.softSkills.removeAt(index);
    if (category == 'tools') _data.tools.removeAt(index);
    notifyListeners();
  }

  // Projects
  void addProject() {
    _data.projects.add(Project());
    notifyListeners();
  }

  void updateProject(int index, {String? name, String? tech, String? desc}) {
    if (name != null) _data.projects[index].name = name;
    if (tech != null) _data.projects[index].technologies = tech;
    if (desc != null) _data.projects[index].description = desc;
    notifyListeners();
  }

  void removeProject(int index) {
    _data.projects.removeAt(index);
    notifyListeners();
  }

  // Customization
  void changeTemplate(String id) {
    _data.templateId = id;
    notifyListeners();
  }

  void changeColor(int color) {
    _data.accentColor = color;
    notifyListeners();
  }

  void changeFontSize(String size) {
    _data.fontSize = size;
    notifyListeners();
  }

  void toggleSection(String section, bool value) {
    if (section == 'summary') _data.showSummary = value;
    if (section == 'projects') _data.showProjects = value;
    notifyListeners();
  }
}

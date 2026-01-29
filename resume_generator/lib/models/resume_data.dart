import 'dart:typed_data';

class ResumeData {
  String name;
  String email;
  String phone;
  String location;
  String linkedin;
  String portfolio;
  String summary;
  Uint8List? profileImage;
  
  List<WorkExperience> experience;
  List<Education> education;
  List<String> technicalSkills;
  List<String> softSkills;
  List<String> tools;
  List<Project> projects;

  // Customization
  String templateId; // minimalist, professional, modern
  int accentColor; // Hex value
  String fontSize; // small, medium, large
  bool showSummary;
  bool showProjects;

  ResumeData({
    this.name = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.linkedin = '',
    this.portfolio = '',
    this.summary = '',
    this.profileImage,
    List<WorkExperience>? experience,
    List<Education>? education,
    List<String>? technicalSkills,
    List<String>? softSkills,
    List<String>? tools,
    List<Project>? projects,
    this.templateId = 'minimalist',
    this.accentColor = 0xFF2196F3, // Default Blue
    this.fontSize = 'medium',
    this.showSummary = true,
    this.showProjects = true,
  })  : experience = experience ?? [],
        education = education ?? [],
        technicalSkills = technicalSkills ?? [],
        softSkills = softSkills ?? [],
        tools = tools ?? [],
        projects = projects ?? [];
}

class WorkExperience {
  String jobTitle;
  String company;
  String startDate;
  String endDate;
  String location;
  List<String> bulletPoints;

  WorkExperience({
    this.jobTitle = '',
    this.company = '',
    this.startDate = '',
    this.endDate = '',
    this.location = '',
    List<String>? bulletPoints,
  }) : bulletPoints = bulletPoints ?? [];
}

class Education {
  String degree;
  String institution;
  String dates;
  String? gpa;

  Education({
    this.degree = '',
    this.institution = '',
    this.dates = '',
    this.gpa,
  });
}

class Project {
  String name;
  String technologies;
  String description;

  Project({
    this.name = '',
    this.technologies = '',
    this.description = '',
  });
}

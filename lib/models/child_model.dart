import 'package:equatable/equatable.dart';

enum ProfileType { basic, premium }

class Child extends Equatable {
  final String id;
  final String parentId;
  final String firstName;
  final String lastName;
  final DateTime dateOfBirth;
  final String currentClass;
  final String? previousSchool;
  final String? profileImageUrl;
  final ProfileType profileType;
  final AcademicPerformance? academicPerformance;
  final List<Talent> talents;
  final List<Achievement> achievements;
  final Assessment? talentAssessment;
  final Assessment? academicAssessment;
  final ProfessionalCV? professionalCV;
  final bool isVisibleToSchools;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Child({
    required this.id,
    required this.parentId,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.currentClass,
    this.previousSchool,
    this.profileImageUrl,
    this.profileType = ProfileType.basic,
    this.academicPerformance,
    this.talents = const [],
    this.achievements = const [],
    this.talentAssessment,
    this.academicAssessment,
    this.professionalCV,
    this.isVisibleToSchools = true,
    required this.createdAt,
    required this.updatedAt,
  });

  String get fullName => '$firstName $lastName';
  int get age => DateTime.now().difference(dateOfBirth).inDays ~/ 365;

  @override
  List<Object?> get props => [
        id,
        parentId,
        firstName,
        lastName,
        dateOfBirth,
        currentClass,
        previousSchool,
        profileImageUrl,
        profileType,
        academicPerformance,
        talents,
        achievements,
        talentAssessment,
        academicAssessment,
        professionalCV,
        isVisibleToSchools,
        createdAt,
        updatedAt,
      ];
}

class AcademicPerformance extends Equatable {
  final double? overallGPA;
  final Map<String, double> subjectScores;
  final String? gradeLevel;
  final List<String>? strengths;
  final List<String>? areasForImprovement;

  const AcademicPerformance({
    this.overallGPA,
    this.subjectScores = const {},
    this.gradeLevel,
    this.strengths,
    this.areasForImprovement,
  });

  @override
  List<Object?> get props => [
        overallGPA,
        subjectScores,
        gradeLevel,
        strengths,
        areasForImprovement,
      ];
}

class Talent extends Equatable {
  final String id;
  final String category; // e.g., "Sports", "Arts", "Music", "STEM"
  final String title;
  final String description;
  final String? level; // e.g., "Beginner", "Intermediate", "Advanced", "Professional"
  final List<String>? certifications;
  final List<String>? achievements;

  const Talent({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    this.level,
    this.certifications,
    this.achievements,
  });

  @override
  List<Object?> get props => [id, category, title, description, level, certifications, achievements];
}

class Achievement extends Equatable {
  final String id;
  final String title;
  final String description;
  final String category; // e.g., "Competition", "Award", "Leadership", "Recognition"
  final DateTime date;
  final String? organizer;
  final String? level; // e.g., "School", "District", "National", "International"
  final String? certificateUrl;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.date,
    this.organizer,
    this.level,
    this.certificateUrl,
  });

  @override
  List<Object?> get props => [id, title, description, category, date, organizer, level, certificateUrl];
}

class Assessment extends Equatable {
  final String id;
  final String childId;
  final AssessmentType type;
  final Map<String, dynamic> results;
  final String? grade;
  final String? summary;
  final DateTime conductedDate;
  final String? conductedBy;
  final String? reportUrl;

  const Assessment({
    required this.id,
    required this.childId,
    required this.type,
    required this.results,
    this.grade,
    this.summary,
    required this.conductedDate,
    this.conductedBy,
    this.reportUrl,
  });

  @override
  List<Object?> get props => [id, childId, type, results, grade, summary, conductedDate, conductedBy, reportUrl];
}

enum AssessmentType { talent, academic }

class ProfessionalCV extends Equatable {
  final String id;
  final String childId;
  final String cvUrl;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const ProfessionalCV({
    required this.id,
    required this.childId,
    required this.cvUrl,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, childId, cvUrl, createdAt, updatedAt];
}



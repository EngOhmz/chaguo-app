import 'package:equatable/equatable.dart';

enum SchoolVerificationStatus { pending, verified, rejected }

class School extends Equatable {
  final String id;
  final String userId; // Reference to User account
  final String name;
  final String? description;
  final String address;
  final String city;
  final String country;
  final String? website;
  final String? phone;
  final String? email;
  final String? logoUrl;
  final SchoolVerificationStatus verificationStatus;
  final List<String>? registrationDocuments;
  final List<String>? accreditationDocuments;
  final String? registrationNumber;
  final List<String>? gradeLevels; // e.g., ["Primary", "Secondary", "High School"]
  final double? annualTuitionFee;
  final DateTime createdAt;
  final DateTime? verifiedAt;
  final String? verifiedBy; // Admin ID

  const School({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    required this.address,
    required this.city,
    required this.country,
    this.website,
    this.phone,
    this.email,
    this.logoUrl,
    this.verificationStatus = SchoolVerificationStatus.pending,
    this.registrationDocuments,
    this.accreditationDocuments,
    this.registrationNumber,
    this.gradeLevels,
    this.annualTuitionFee,
    required this.createdAt,
    this.verifiedAt,
    this.verifiedBy,
  });

  bool get isVerified => verificationStatus == SchoolVerificationStatus.verified;

  @override
  List<Object?> get props => [
        id,
        userId,
        name,
        description,
        address,
        city,
        country,
        website,
        phone,
        email,
        logoUrl,
        verificationStatus,
        registrationDocuments,
        accreditationDocuments,
        registrationNumber,
        gradeLevels,
        annualTuitionFee,
        createdAt,
        verifiedAt,
        verifiedBy,
      ];
}

class StudentInterestRequest extends Equatable {
  final String id;
  final String schoolId;
  final String childId;
  final String parentId;
  final DateTime requestedAt;
  final InterestStatus status;
  final String? message;
  final String? adminNotes;
  final DateTime? respondedAt;
  final bool? offerAccepted;
  final double? offeredTuitionFee;
  final DateTime? offerExpiryDate;

  const StudentInterestRequest({
    required this.id,
    required this.schoolId,
    required this.childId,
    required this.parentId,
    required this.requestedAt,
    this.status = InterestStatus.pending,
    this.message,
    this.adminNotes,
    this.respondedAt,
    this.offerAccepted,
    this.offeredTuitionFee,
    this.offerExpiryDate,
  });

  @override
  List<Object?> get props => [
        id,
        schoolId,
        childId,
        parentId,
        requestedAt,
        status,
        message,
        adminNotes,
        respondedAt,
        offerAccepted,
        offeredTuitionFee,
        offerExpiryDate,
      ];
}

enum InterestStatus { pending, approved, rejected, offerMade, offerAccepted, offerDeclined, completed }



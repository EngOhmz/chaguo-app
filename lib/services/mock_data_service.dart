import '../models/user_model.dart';
import '../models/child_model.dart';
import '../models/school_model.dart';
import '../models/commission_model.dart';

class MockDataService {
  // Mock Users
  static User getMockParent() {
    return User(
      id: 'parent_1',
      email: 'parent@test.com',
      name: 'John Doe',
      role: UserRole.parent,
      phone: '+1234567890',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      isVerified: true,
    );
  }

  static User getMockSchool() {
    return User(
      id: 'school_user_1',
      email: 'school@test.com',
      name: 'Elite Academy',
      role: UserRole.school,
      phone: '+1234567891',
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      isVerified: true,
    );
  }

  static User getMockAdmin() {
    return User(
      id: 'admin_1',
      email: 'admin@test.com',
      name: 'Admin User',
      role: UserRole.admin,
      createdAt: DateTime.now().subtract(const Duration(days: 100)),
      isVerified: true,
    );
  }

  // Mock Children
  static List<Child> getMockChildren() {
    return [
      Child(
        id: 'child_1',
        parentId: 'parent_1',
        firstName: 'Emma',
        lastName: 'Johnson',
        dateOfBirth: DateTime(2015, 5, 15),
        currentClass: 'Grade 3',
        previousSchool: 'Elementary School',
        profileType: ProfileType.premium,
        academicPerformance: AcademicPerformance(
          overallGPA: 4.5,
          subjectScores: {
            'Mathematics': 4.8,
            'Science': 4.6,
            'English': 4.7,
            'Arts': 5.0,
          },
          gradeLevel: 'Above Average',
          strengths: ['Mathematics', 'Arts', 'Critical Thinking'],
        ),
        talents: [
          Talent(
            id: 't1',
            category: 'Arts',
            title: 'Painting',
            description: 'Exceptional artistic talent with multiple awards',
            level: 'Advanced',
            certifications: ['Art Certification Level 2'],
            achievements: ['Regional Art Competition Winner 2024'],
          ),
          Talent(
            id: 't2',
            category: 'Music',
            title: 'Piano',
            description: 'Grade 5 piano with distinction',
            level: 'Intermediate',
          ),
        ],
        achievements: [
          Achievement(
            id: 'a1',
            title: 'Art Competition Winner',
            description: 'First place in regional art competition',
            category: 'Competition',
            date: DateTime(2024, 3, 10),
            organizer: 'Regional Arts Council',
            level: 'Regional',
          ),
          Achievement(
            id: 'a2',
            title: 'Math Olympiad Participant',
            description: 'Participated in national math olympiad',
            category: 'Competition',
            date: DateTime(2024, 2, 15),
            level: 'National',
          ),
        ],
        talentAssessment: Assessment(
          id: 'assess_1',
          childId: 'child_1',
          type: AssessmentType.talent,
          results: {
            'Artistic Ability': 'Exceptional',
            'Creative Thinking': 'High',
            'Technical Skills': 'Advanced',
          },
          grade: 'A+',
          summary: 'Exceptional artistic talent with strong creative thinking',
          conductedDate: DateTime(2024, 1, 20),
          conductedBy: 'ScholarLinks Assessment Team',
        ),
        academicAssessment: Assessment(
          id: 'assess_2',
          childId: 'child_1',
          type: AssessmentType.academic,
          results: {
            'Overall Score': '95%',
            'Reading Comprehension': '98%',
            'Mathematical Reasoning': '92%',
          },
          grade: 'A',
          summary: 'Strong academic performance across all subjects',
          conductedDate: DateTime(2024, 1, 25),
          conductedBy: 'ScholarLinks Assessment Team',
        ),
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
        updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Child(
        id: 'child_2',
        parentId: 'parent_1',
        firstName: 'Michael',
        lastName: 'Chen',
        dateOfBirth: DateTime(2014, 8, 20),
        currentClass: 'Grade 4',
        profileType: ProfileType.basic,
        talents: [
          Talent(
            id: 't3',
            category: 'STEM',
            title: 'Mathematics',
            description: 'Outstanding math skills',
            level: 'Advanced',
          ),
        ],
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }

  // Mock Schools
  static List<School> getMockSchools() {
    return [
      School(
        id: 'school_1',
        userId: 'school_user_1',
        name: 'Elite Academy',
        description: 'A prestigious institution focused on academic excellence',
        address: '123 Education Street',
        city: 'Nairobi',
        country: 'Kenya',
        website: 'https://eliteacademy.edu',
        phone: '+1234567891',
        email: 'info@eliteacademy.edu',
        verificationStatus: SchoolVerificationStatus.verified,
        registrationNumber: 'REG-2024-001',
        gradeLevels: ['Primary', 'Secondary', 'High School'],
        annualTuitionFee: 50000,
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        verifiedAt: DateTime.now().subtract(const Duration(days: 15)),
        verifiedBy: 'admin_1',
      ),
      School(
        id: 'school_2',
        userId: 'school_user_2',
        name: 'ABC Academy',
        address: '456 Learning Avenue',
        city: 'Mombasa',
        country: 'Kenya',
        verificationStatus: SchoolVerificationStatus.pending,
        registrationNumber: 'REG-2024-002',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];
  }

  // Mock Commissions
  static List<Commission> getMockCommissions() {
    return [
      Commission(
        id: 'comm_1',
        studentInterestRequestId: 'req_1',
        schoolId: 'school_1',
        childId: 'child_1',
        parentId: 'parent_1',
        annualTuitionFee: 50000,
        commissionAmount: 7500,
        status: CommissionStatus.paid,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        paidAt: DateTime.now().subtract(const Duration(days: 5)),
        invoiceNumber: 'INV-2024-001',
        paymentReference: 'PAY-REF-001',
      ),
      Commission(
        id: 'comm_2',
        studentInterestRequestId: 'req_2',
        schoolId: 'school_1',
        childId: 'child_2',
        parentId: 'parent_1',
        annualTuitionFee: 45000,
        commissionAmount: 6750,
        status: CommissionStatus.invoiced,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        invoicedAt: DateTime.now().subtract(const Duration(days: 2)),
        invoiceNumber: 'INV-2024-002',
      ),
    ];
  }
}


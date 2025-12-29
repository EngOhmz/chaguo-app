import 'package:equatable/equatable.dart';

enum CommissionStatus { pending, invoiced, paid, cancelled }

class Commission extends Equatable {
  final String id;
  final String studentInterestRequestId;
  final String schoolId;
  final String childId;
  final String parentId;
  final double annualTuitionFee;
  final double commissionAmount; // 15% of annualTuitionFee
  final CommissionStatus status;
  final DateTime createdAt;
  final DateTime? invoicedAt;
  final DateTime? paidAt;
  final String? invoiceNumber;
  final String? paymentReference;

  const Commission({
    required this.id,
    required this.studentInterestRequestId,
    required this.schoolId,
    required this.childId,
    required this.parentId,
    required this.annualTuitionFee,
    required this.commissionAmount,
    this.status = CommissionStatus.pending,
    required this.createdAt,
    this.invoicedAt,
    this.paidAt,
    this.invoiceNumber,
    this.paymentReference,
  });

  @override
  List<Object?> get props => [
        id,
        studentInterestRequestId,
        schoolId,
        childId,
        parentId,
        annualTuitionFee,
        commissionAmount,
        status,
        createdAt,
        invoicedAt,
        paidAt,
        invoiceNumber,
        paymentReference,
      ];
}



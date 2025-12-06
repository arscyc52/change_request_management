class DashboardStats {
  final String id;
  final int totalCrf;
  final int pendingApproval;
  final int crfApproved;
  final int crfRejected;
  final int crfImplemented;
  final int implementationSuccessfull;
  final int implementationRollback;
  final String updatedAt;
  final int pendingReview;
  final int crfCompleted;

  DashboardStats({
    required this.id,
    required this.totalCrf,
    required this.pendingApproval,
    required this.crfApproved,
    required this.crfRejected,
    required this.crfImplemented,
    required this.implementationSuccessfull,
    required this.implementationRollback,
    required this.updatedAt,
    required this.pendingReview,
    required this.crfCompleted,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      id: json['id'] ?? '',
      totalCrf: json['total_crf'] ?? 0,
      pendingApproval: json['pending_approval'] ?? 0,
      crfApproved: json['crf_approved'] ?? 0,
      crfRejected: json['crf_rejected'] ?? 0,
      crfImplemented: json['crf_implemented'] ?? 0,
      implementationSuccessfull: json['implementation_successfull'] ?? 0,
      implementationRollback: json['implementation_rollback'] ?? 0,
      updatedAt: json['updated_at'] ?? '',
      pendingReview: json['pending_review'] ?? 0,
      crfCompleted: json['crf_completed'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'total_crf': totalCrf,
      'pending_approval': pendingApproval,
      'crf_approved': crfApproved,
      'crf_rejected': crfRejected,
      'crf_implemented': crfImplemented,
      'implementation_successfull': implementationSuccessfull,
      'implementation_rollback': implementationRollback,
      'updated_at': updatedAt,
      'pending_review': pendingReview,
      'crf_completed': crfCompleted,
    };
  }
}

enum VerificationStatus {
  unknown,
  verified,
  failed;

  bool get isVerified => this == VerificationStatus.verified;
  bool get isFailed => this == VerificationStatus.failed;
}

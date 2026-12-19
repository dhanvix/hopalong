import '../generated/protocol.dart';

/// Rule-based acceptance probability estimate (honest heuristic, not a guarantee).
class AcceptanceEstimate {
  const AcceptanceEstimate({
    required this.probability,
    required this.label,
    required this.reason,
  });

  final int probability;
  final String label;
  final String reason;
}

/// Computes acceptance probability BEFORE a rider sends a request.
abstract final class AcceptanceProbability {
  static AcceptanceEstimate compute({
    required String matchTier,
    required int timeDiffMinutes,
    required AppUser driver,
    required VerificationRecord verification,
    required int availableSeats,
  }) {
    final reasons = <String>[];

    // Base score from match tier
    var score = matchTier == 'direct_overlap' ? 50 : 35;
    reasons.add(
      matchTier == 'direct_overlap' ? 'Direct overlap' : 'Meet-point hop',
    );

    // Tightness of departure window
    final absDiff = timeDiffMinutes.abs();
    if (absDiff <= 5) {
      score += 15;
    } else if (absDiff <= 15) {
      score += 8;
    }

    // Driver reliability scaled up to +15
    final relScore = driver.reliabilityScore.clamp(0, 100);
    score += ((relScore / 100.0) * 15).round();
    if (relScore >= 85) {
      reasons.add('reliable driver');
    }

    // Verification completeness
    final hasVerifiedDigiLocker =
        verification.aadhaarStatus == 'verified_digilocker' ||
        verification.dlStatus == 'verified_digilocker' ||
        verification.rcStatus == 'verified_digilocker' ||
        verification.verificationMethod == 'digilocker_demo';
    final hasPendingManual =
        verification.aadhaarStatus == 'pending_manual' ||
        verification.dlStatus == 'pending_review' ||
        verification.rcStatus == 'pending_review';
    if (hasVerifiedDigiLocker) {
      score += 10;
      reasons.add('verified docs');
    } else if (hasPendingManual) {
      score += 5;
      reasons.add('docs submitted');
    }

    // Seat cushion
    if (availableSeats >= 2) {
      score += 10;
    } else if (availableSeats == 1) {
      score += 5;
    }

    final clamped = score.clamp(25, 95);
    final label = clamped >= 75 ? 'High' : (clamped >= 55 ? 'Good' : 'Low');

    return AcceptanceEstimate(
      probability: clamped,
      label: label,
      reason: reasons.join(' · '),
    );
  }
}

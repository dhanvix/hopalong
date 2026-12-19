import 'package:hopalong_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given AppUser Phase 2 endpoints', (sessionBuilder, endpoints) {
    test(
      'seedDemoData is idempotent and seeds realistic verification records and document badges',
      () async {
        final firstRun = await endpoints.appUser.seedDemoData(sessionBuilder);
        expect(firstRun, hasLength(4));

        final secondRun = await endpoints.appUser.seedDemoData(sessionBuilder);
        expect(secondRun, hasLength(4));

        final allUsers = await endpoints.appUser.getDemoUsers(sessionBuilder);
        expect(allUsers, hasLength(4));

        final byName = {for (final user in allUsers) user.name: user};
        expect(byName.keys, containsAll(['Arjun', 'Riya', 'Kabir', 'Meera']));

        for (final user in allUsers) {
          expect(user.reliabilityScore, 100);
          expect(user.streakCount, 0);
          expect(user.points, 0);
        }

        // Arjun: Phone OTP, MRCET Email, Live Selfie, Aadhaar (Offline e-KYC)
        final arjunProfile = await endpoints.appUser.getUserTrustProfile(
          sessionBuilder,
          byName['Arjun']!.id!,
        );
        expect(
          arjunProfile.verification.aadhaarStatus,
          'verified_offline_ekyc',
        );
        expect(arjunProfile.verification.dlStatus, 'none');
        expect(arjunProfile.verification.rcStatus, 'none');
        expect(
          arjunProfile.documents
              .map((d) => '${d.documentName} · ${d.sourceLabel}')
              .toList(),
          [
            'Aadhaar · Offline e-KYC',
            'Phone OTP · Verified',
            'MRCET Email · Verified',
            'Live Selfie · Verified',
          ],
        );

        // Riya: DigiLocker Aadhaar, DL, RC + Phone, Email, Selfie
        final riyaProfile = await endpoints.appUser.getUserTrustProfile(
          sessionBuilder,
          byName['Riya']!.id!,
        );
        expect(riyaProfile.verification.aadhaarStatus, 'verified_digilocker');
        expect(riyaProfile.verification.dlStatus, 'verified_digilocker');
        expect(riyaProfile.verification.rcStatus, 'verified_digilocker');
        expect(
          riyaProfile.documents
              .map((d) => '${d.documentName} · ${d.sourceLabel}')
              .toList(),
          [
            'Aadhaar · DigiLocker',
            'Driving License · DigiLocker',
            'RC · DigiLocker',
            'Phone OTP · Verified',
            'MRCET Email · Verified',
            'Live Selfie · Verified',
          ],
        );

        // Kabir: Pending manual Aadhaar, DL, RC
        final kabirProfile = await endpoints.appUser.getUserTrustProfile(
          sessionBuilder,
          byName['Kabir']!.id!,
        );
        expect(kabirProfile.verification.aadhaarStatus, 'pending_manual');
        expect(kabirProfile.verification.dlStatus, 'pending_review');
        expect(kabirProfile.verification.rcStatus, 'pending_review');
        expect(
          kabirProfile.documents.where((d) => d.status == 'pending').length,
          3,
        );
        expect(
          kabirProfile.documents
              .map((d) => '${d.documentName} · ${d.sourceLabel}')
              .toList(),
          [
            'Aadhaar · Submitted - Pending',
            'Driving License · Pending Review',
            'RC · Pending Review',
            'Phone OTP · Verified',
            'MRCET Email · Verified',
            'Live Selfie · Verified',
          ],
        );

        // Meera: Women-Only + DigiLocker docs
        final meeraProfile = await endpoints.appUser.getUserTrustProfile(
          sessionBuilder,
          byName['Meera']!.id!,
        );
        expect(meeraProfile.user.womenOnlyPreference, isTrue);
        expect(meeraProfile.verification.verificationMethod, 'digilocker_demo');
        expect(meeraProfile.documents.length, 6);
      },
    );

    test(
      'OTP verification works for phone and campus email, formats orgName, and rejects reuse',
      () async {
        final created = await endpoints.appUser.signInOrCreateByIdentifier(
          sessionBuilder,
          '+91 90000 12345',
          'Ananya',
          'rider',
        );
        expect(created.documents, isEmpty);

        // Phone OTP
        final phoneOtp = await endpoints.appUser.requestOtp(
          sessionBuilder,
          '+91 90000 12345',
          'phone',
        );
        expect(phoneOtp.isDemoMode, isTrue);
        expect(phoneOtp.demoOtpCode.length, 6);

        final afterPhone = await endpoints.appUser.verifyOtp(
          sessionBuilder,
          created.user.id!,
          '+91 90000 12345',
          'phone',
          phoneOtp.demoOtpCode,
        );
        expect(afterPhone.verification.phoneVerified, isTrue);
        expect(
          afterPhone.documents.any((d) => d.documentName == 'Phone OTP'),
          isTrue,
        );

        // Reusing the same OTP must fail
        await expectLater(
          () => endpoints.appUser.verifyOtp(
            sessionBuilder,
            created.user.id!,
            '+91 90000 12345',
            'phone',
            phoneOtp.demoOtpCode,
          ),
          throwsA(isA<VerificationException>()),
        );

        // Email OTP with mrcet.ac.in extracts orgDomain and formats orgName
        final emailOtp = await endpoints.appUser.requestOtp(
          sessionBuilder,
          'ananya@mrcet.ac.in',
          'email',
        );
        final afterEmail = await endpoints.appUser.verifyOtp(
          sessionBuilder,
          created.user.id!,
          'ananya@mrcet.ac.in',
          'email',
          emailOtp.demoOtpCode,
        );
        expect(afterEmail.verification.emailVerified, isTrue);
        expect(afterEmail.verification.orgDomain, 'mrcet.ac.in');
        expect(afterEmail.user.orgName, 'MRCET');
        expect(
          afterEmail.documents.any((d) => d.documentName == 'MRCET Email'),
          isTrue,
        );
      },
    );

    test(
      'DigiLocker demo and manual verification set exact document statuses with masked refs only',
      () async {
        final created = await endpoints.appUser.signInOrCreateByIdentifier(
          sessionBuilder,
          'rohan@mrcet.ac.in',
          'Rohan',
          'driver_car',
        );
        final userId = created.user.id!;

        // Manual masked photo + pending DL/RC (passing a long Aadhaar string should keep strictly last 4)
        final manual = await endpoints.appUser.submitManualVerification(
          sessionBuilder,
          userId,
          'masked_photo',
          '1234 5678 9012',
          'TS0912345678',
          'TS09AB1234',
          true,
        );
        expect(manual.verification.aadhaarStatus, 'pending_manual');
        expect(manual.verification.maskedAadhaarLast4, '9012');
        expect(manual.verification.dlStatus, 'pending_review');
        expect(manual.verification.rcStatus, 'pending_review');
        expect(manual.verification.selfieVerified, isTrue);
        expect(manual.verification.dlNumberMasked, contains('••••'));
        expect(manual.verification.rcNumberMasked, contains('••••'));
        expect(
          manual.documents.where((d) => d.status == 'pending').length,
          3,
        );

        // DigiLocker demo upgrades to verified_digilocker
        final digi = await endpoints.appUser.submitDigiLockerDemo(
          sessionBuilder,
          userId,
          true,
        );
        expect(digi.verification.verificationMethod, 'digilocker_demo');
        expect(digi.verification.aadhaarStatus, 'verified_digilocker');
        expect(digi.verification.dlStatus, 'verified_digilocker');
        expect(digi.verification.rcStatus, 'verified_digilocker');
        expect(
          digi.documents.every((d) => d.status == 'verified'),
          isTrue,
        );

        // Safety settings persist cleanly
        final safety = await endpoints.appUser.updateSafetySettings(
          sessionBuilder,
          userId,
          true,
          'Priya',
          '+91 98480 99999',
        );
        expect(safety.user.womenOnlyPreference, isTrue);
        expect(safety.user.emergencyContactName, 'Priya');
        expect(safety.user.emergencyContactPhone, '+91 98480 99999');
      },
    );
  });
}

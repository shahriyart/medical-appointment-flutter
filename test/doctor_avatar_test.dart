import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medical_appointment_app/features/doctors/data/doctor_models.dart';
import 'package:medical_appointment_app/features/doctors/presentation/doctor_avatar.dart';

import 'helpers/doctors.dart';

Future<void> pumpAvatar(WidgetTester tester, {String? photoUrl}) => tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: DoctorAvatar(name: 'علی رضایی', photoUrl: photoUrl)),
      ),
    );

void main() {
  test('Doctor parses photo_url, and null when absent', () {
    final withPhoto = Doctor.fromJson(doctorJson(1, photo: 'https://api.test/uploads/doctors/a.jpg'));
    final without = Doctor.fromJson(doctorJson(2));

    expect(withPhoto.photoUrl, 'https://api.test/uploads/doctors/a.jpg');
    expect(without.photoUrl, isNull);
  });

  testWidgets('shows the initial when there is no photo', (tester) async {
    await pumpAvatar(tester);

    expect(find.text('ع'), findsOneWidget);
    expect(find.byKey(const Key('doctorPhoto')), findsNothing);
  });

  testWidgets('treats an empty url as no photo', (tester) async {
    await pumpAvatar(tester, photoUrl: '');

    expect(find.text('ع'), findsOneWidget);
    expect(find.byKey(const Key('doctorPhoto')), findsNothing);
  });

  testWidgets('uses a network image when a photo url exists', (tester) async {
    await pumpAvatar(tester, photoUrl: 'https://api.test/uploads/doctors/a.jpg');

    expect(find.byKey(const Key('doctorPhoto')), findsOneWidget);
    // تا رسیدن عکس (در تست هرگز نمی‌رسد) حرف اول دیده می‌شود
    expect(find.text('ع'), findsOneWidget);
  });
}

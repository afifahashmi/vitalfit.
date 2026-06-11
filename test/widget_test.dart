import 'package:flutter_test/flutter_test.dart';

import 'package:vitalfit/firebase_options.dart';

void main() {
  test('Firebase options target the VitalFit project', () {
    expect(DefaultFirebaseOptions.android.projectId, 'vitalfit-d14b6');
    expect(DefaultFirebaseOptions.web.projectId, 'vitalfit-d14b6');
  });
}

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:renti/app/app.dart';
import 'package:renti/core/state/app_state.dart';
import 'package:renti/core/database/db_factory_stub.dart'
    if (dart.library.js_interop) 'package:renti/core/database/db_factory_web.dart';
import 'package:renti/firebase_web.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  Object? firebaseError;
  try {
    // En Android lee android/app/google-services.json; en web, firebase_web.dart.
    configurarBaseLocal();
    await Firebase.initializeApp(options: kIsWeb ? firebaseWeb : null);
  } catch (e) {
    firebaseError = e;
  }

  await appState.cargarPreferencias();
  runApp(
    firebaseError == null
        ? const RentiApp()
        : FirebaseSetupErrorApp(error: firebaseError),
  );
}

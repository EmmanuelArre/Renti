import 'package:firebase_core/firebase_core.dart';

/// Configuración de la app **web** en Firebase.
/// Consola -> Configuración del proyecto -> Tus apps -> Agregar app -> Web.
/// Copia `apiKey` y `appId` de `firebaseConfig` y pégalos aquí.
const firebaseWeb = FirebaseOptions(
  apiKey: 'AIzaSyBvqa_QS1VG2y9YWDKOO9riMU6v1M4wtQU',
  appId: '1:522624109912:web:edc3d29d318ae46eba292d',
  messagingSenderId: '522624109912',
  projectId: 'renti-56440',
  authDomain: 'renti-56440.firebaseapp.com',
  storageBucket: 'renti-56440.firebasestorage.app',
);

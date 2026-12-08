import 'package:firebase_core/firebase_core.dart';

/// Configuración de la app **web** en Firebase.
/// Consola -> Configuración del proyecto -> Tus apps -> Agregar app -> Web.
/// Copia `apiKey` y `appId` de `firebaseConfig` y pégalos aquí.
const firebaseWeb = FirebaseOptions(
  apiKey: 'PEGA_AQUI_EL_API_KEY',
  appId: 'PEGA_AQUI_EL_APP_ID',
  messagingSenderId: '522624109912',
  projectId: 'renti-56440',
  authDomain: 'renti-56440.firebaseapp.com',
  storageBucket: 'renti-56440.firebasestorage.app',
);

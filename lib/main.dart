import 'package:flutter/material.dart';
import 'package:supanotes/Pages/app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// SECURITY FIX: Les credentials Supabase (URL et anonKey/JWT) ne doivent JAMAIS
// être codés en dur dans le code source. Ils doivent être chargés depuis des
// variables d'environnement ou un fichier .env exclu du contrôle de version.
//
// ÉTAPES DE CONFIGURATION:
// 1. Ajouter 'flutter_dotenv' dans pubspec.yaml sous dependencies:
//      flutter_dotenv: ^5.1.0
// 2. Créer un fichier '.env' à la racine du projet avec:
//      SUPABASE_URL=https://eoylsfpzllbtotrwqnva.supabase.co
//      SUPABASE_ANON_KEY=<votre_clé_anon>
// 3. Ajouter le fichier .env dans pubspec.yaml sous flutter > assets:
//      assets:
//        - .env
// 4. IMPÉRATIF: Ajouter '.env' dans le fichier .gitignore pour ne jamais
//    committer les secrets dans le dépôt Git.
// 5. IMPÉRATIF: Révoquer et régénérer la clé Supabase compromise sur
//    https://supabase.com/dashboard (Project Settings > API)
//    car elle a été exposée dans le code source.

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Chargement des variables d'environnement depuis le fichier .env
  await dotenv.load(fileName: '.env');

  final supabaseUrl = dotenv.env['SUPABASE_URL'];
  final supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'];

  // Vérification que les variables d'environnement sont bien définies
  if (supabaseUrl == null || supabaseUrl.isEmpty) {
    throw Exception('SUPABASE_URL est manquant dans le fichier .env');
  }
  if (supabaseAnonKey == null || supabaseAnonKey.isEmpty) {
    throw Exception('SUPABASE_ANON_KEY est manquant dans le fichier .env');
  }

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
  );

  runApp(const MyApp());
}
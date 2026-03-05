import 'package:flutter/material.dart';
import 'package:supanotes/Pages/app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async
{
  // Chargement des variables d'environnement depuis le fichier .env
  // Ne jamais hardcoder des clés/tokens directement dans le code source
  await dotenv.load(fileName: '.env');

  final supabaseUrl = dotenv.env['SUPABASE_URL'];
  final supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'];

  if (supabaseUrl == null || supabaseAnonKey == null) {
    throw Exception('Les variables d\'environnement SUPABASE_URL et SUPABASE_ANON_KEY sont requises.');
  }

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
  );
  runApp(const MyApp());
}
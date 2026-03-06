import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supanotes/Pages/app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async
{
  // Chargement des variables d'environnement depuis le fichier .env
  // IMPORTANT: Ajouter .env dans .gitignore pour ne jamais le committer
  await dotenv.load(fileName: '.env');

  final supabaseUrl = dotenv.env['SUPABASE_URL'];
  final supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'];

  if (supabaseUrl == null || supabaseUrl.isEmpty ||
      supabaseAnonKey == null || supabaseAnonKey.isEmpty) {
    throw Exception(
      'Les variables SUPABASE_URL et SUPABASE_ANON_KEY sont manquantes dans le fichier .env'
    );
  }

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
  );

  runApp(const MyApp());
}
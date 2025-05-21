import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supanotes/Models/notes.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Future<List<Map<String, dynamic>>> loadNotes() async {
    try {
      final response = await Supabase.instance.client
          .from('notes')
          .select()
          .order('date', ascending: false);
      return response;
    } catch (e) {
      print("Erreur lors du chargement des notes : $e");
      return [];
    }
  }

  Future<void> editNote(Map<String, dynamic> note) async {
    String? newText = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        TextEditingController controller =
            TextEditingController(text: note['Notes']);
        return AlertDialog(
          title: Text("Modifier la note"),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: "Entrez le nouveau texte"),
          ),
          actions: [
            TextButton(
              child: Text("Annuler"),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text("OK"),
              onPressed: () => Navigator.of(context).pop(controller.text),
            ),
          ],
        );
      },
    );

    if (newText != null && newText.isNotEmpty) {
      await Supabase.instance.client
          .from('notes')
          .update({'Notes': newText})
          .eq('id', note['id']);
      setState(() {});
    }
  }

  Future<void> deleteNote(Map<String, dynamic> note) async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Confirmer la suppression"),
          content: Text("Voulez-vous vraiment supprimer cette note ?"),
          actions: [
            TextButton(
              child: Text("Annuler"),
              onPressed: () => Navigator.of(context).pop(false),
            ),
            TextButton(
              child: Text("Supprimer"),
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      await Supabase.instance.client
          .from('notes')
          .delete()
          .eq('id', note['id']);
      setState(() {});
    }
  }

  Widget buildNoteCard(Map<String, dynamic> note) {
    return Container(
      margin: const EdgeInsets.all(2),
      child: Card.outlined(
        color: ColorScheme.of(context).surfaceContainer,
        elevation: 10,
        margin: const EdgeInsets.all(6),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              // Colonne texte et date
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(maxHeight: 150),
                      child: SingleChildScrollView(
                        child: Text(
                          note['Notes'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      note['date'] ?? '',
                      style: TextStyle(
                        color: Color.fromARGB(255, 117, 75, 189),
                      ),
                    ),
                  ],
                ),
              ),
              // Colonne icônes
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit),
                      color: Color.fromARGB(255, 2, 160, 37),
                      onPressed: () => editNote(note),
                    ),
                    SizedBox(width: 10),
                    IconButton(
                      icon: Icon(Icons.delete_outline),
                      color: Color.fromARGB(255, 255, 4, 4),
                      onPressed: () => deleteNote(note),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset("assets/logo_sup.png", height: 30),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 10)),
            Text(widget.title),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: loadNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Erreur : ${snapshot.error}"));
          }

          final notes = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(4),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              return buildNoteCard(notes[index]);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed("/route1");
        },
        tooltip: 'Ajouter une note',
        child: const Icon(Icons.app_registration_sharp),
      ),
    );
  }
}

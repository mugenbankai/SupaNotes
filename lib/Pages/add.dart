import 'package:flutter/material.dart';
import 'package:supanotes/Pages/myhomepage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Add extends StatefulWidget {
  const Add({super.key, required this.title});

  final String title;

  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {

  final _formKey = GlobalKey<FormState>();

  String _Texte = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [Text(widget.title)]),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    height: 150,
                    width: 400,
                    margin: const EdgeInsets.all(20),
                    child: Card(
                      elevation: 10,
                      margin: const EdgeInsets.all(6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: TextFormField(
                              decoration: InputDecoration(labelText: 'Text'),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Entrez un texte';
                                }
                                return null;
                              },
                              onSaved: (value) {
                                _Texte = value!;
                              },
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                           onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();
                          
                              // ✅ Insertion dans Supabase
                              await Supabase.instance.client.from('notes').insert({
                                'Notes': _Texte,
                                'date': DateTime.now().toIso8601String().split('T')[0],
                              });
                          
                              print("Texte envoyé dans Supabase : $_Texte");
                          
                              // ✅ Retour à la page d'accueil (sans passer de dataList)
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MyHomePage(
                                    title: "Flutter SupaNotes",
                                  ),
                                ),
                              );
                            }
                          }
                          ,
                            child: Text("Valider"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


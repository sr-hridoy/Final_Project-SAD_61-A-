import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final supabase = Supabase.instance.client;
  bool _loading = false;
  List<Map<String, dynamic>> patients = [];

  @override
  void initState() {
    super.initState();
    _loadPatients();
  }

  Future<void> _loadPatients() async {
    setState(() => _loading = true);
    try {
      final data =
          await supabase
                  .from('hospital_app.patients')
                  .select()
                  .eq('is_deleted', false)
                  .order('created_at', ascending: false)
              as List<dynamic>;

      setState(() {
        patients = data.map((e) => e as Map<String, dynamic>).toList();
      });
    } catch (e) {
      print('Error loading patients: $e');
    }
    setState(() => _loading = false);
  }

  Future<void> _addOrEditPatient([Map<String, dynamic>? patient]) async {
    final firstController = TextEditingController(text: patient?['first_name']);
    final lastController = TextEditingController(text: patient?['last_name']);
    final emailController = TextEditingController(text: patient?['email']);
    final ageController = TextEditingController(
      text: patient?['age']?.toString(),
    );
    final notesController = TextEditingController(text: patient?['notes']);

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(patient == null ? 'Add Patient' : 'Edit Patient'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: firstController,
                decoration: const InputDecoration(labelText: 'First Name'),
              ),
              TextField(
                controller: lastController,
                decoration: const InputDecoration(labelText: 'Last Name'),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: ageController,
                decoration: const InputDecoration(labelText: 'Age'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(labelText: 'Notes'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final data = {
                'first_name': firstController.text,
                'last_name': lastController.text,
                'email': emailController.text,
                'age': int.tryParse(ageController.text),
                'notes': notesController.text,
              };
              try {
                if (patient == null) {
                  await supabase.from('hospital_app.patients').insert(data);
                } else {
                  await supabase
                      .from('hospital_app.patients')
                      .update(data)
                      .eq('id', patient['id']);
                }
                Navigator.pop(context);
                _loadPatients();
              } catch (e) {
                print('Error saving patient: $e');
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _deletePatient(Map<String, dynamic> patient) async {
    try {
      await supabase
          .from('hospital_app.patients')
          .update({
            'is_deleted': true,
            'deleted_at': DateTime.now().toIso8601String(),
          })
          .eq('id', patient['id']);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Patient deleted'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () async {
              await supabase
                  .from('hospital_app.patients')
                  .update({'is_deleted': false, 'deleted_at': null})
                  .eq('id', patient['id']);
              _loadPatients();
            },
          ),
        ),
      );
      _loadPatients();
    } catch (e) {
      print('Error deleting patient: $e');
    }
  }

  void _showMenu() {
    showMenu(
      context: context,
      position: const RelativeRect.fromLTRB(1000, 80, 10, 0),
      items: [
        const PopupMenuItem(value: 'about', child: Text('About')),
        const PopupMenuItem(value: 'logout', child: Text('Logout')),
      ],
    ).then((value) {
      if (value == 'logout') {
        Supabase.instance.client.auth.signOut();
      } else if (value == 'about') {
        showAboutDialog(
          context: context,
          applicationName: 'Hospital App',
          applicationVersion: '1.0',
          children: [const Text('This is a simple hospital management app.')],
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patients'),
        actions: [
          IconButton(onPressed: _showMenu, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadPatients,
              child: ListView.builder(
                itemCount: patients.length,
                itemBuilder: (_, i) {
                  final patient = patients[i];
                  return ListTile(
                    title: Text(
                      '${patient['first_name']} ${patient['last_name']}',
                    ),
                    subtitle: Text(
                      'Email: ${patient['email'] ?? ''}  Age: ${patient['age'] ?? ''}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _addOrEditPatient(patient),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => _deletePatient(patient),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addOrEditPatient(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

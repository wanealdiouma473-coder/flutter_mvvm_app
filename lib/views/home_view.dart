import 'package:flutter/material.dart';
import '../view_models/user_view_model.dart';

class HomeView extends StatefulWidget {
  final UserViewModel viewModel;

  const HomeView({super.key, required this.viewModel});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Annuaire MVVM'),
        centerTitle: true,
      ),
      body: AnimatedBuilder(
        animation: widget.viewModel,
        builder: (context, _) {
          final state = widget.viewModel.state;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _stateButton('Loading', widget.viewModel.loadUsers),
                    _stateButton('Data', widget.viewModel.loadUsers),
                    _stateButton('Empty', widget.viewModel.loadEmpty),
                    _stateButton('Error', widget.viewModel.loadError),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  state.message,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(child: _buildBody(state)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(UserViewState state) {
    if (state.isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Chargement des utilisateurs...'),
          ],
        ),
      );
    }

    if (state.title == 'Data') {
      return ListView.builder(
        itemCount: state.users.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final user = state.users[index];
          return Card(
            child: ListTile(
              title: Text(user.name),
              subtitle: Text(user.email),
            ),
          );
        },
      );
    }

    if (state.title == 'Empty') {
      return const Center(child: Text('Aucun utilisateur à afficher.'));
    }

    return const Center(child: Text('Erreur de chargement des utilisateurs.'));
  }

  Widget _stateButton(String label, Future<void> Function() onPressed) {
    return ElevatedButton(
      onPressed: () => onPressed(),
      child: Text(label),
    );
  }
}

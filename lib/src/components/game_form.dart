import 'package:fl_app/src/providers/game_form_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GameForm extends ConsumerWidget {
  const GameForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // we're reading from the class the notifier to get its instances
    final provider = ref.read(gameFormProvider.notifier);
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Form(
        key: provider.formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              validator: provider.nameValidator,
              controller: provider.nameController,
              decoration: InputDecoration(label: Text('Name')),
            ),
            TextFormField(
              validator: provider.consoleValidator,
              controller: provider.consoleController,
              decoration: InputDecoration(label: Text('Console')),
            ),
            TextFormField(
              validator: provider.releaseYearValidator,
              controller: provider.releaseYearController,
              decoration: InputDecoration(label: Text('Release year')),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      provider.clear();
                      Navigator.of(context).pop();
                    },
                    child: Text('Cancel', style: TextStyle(color: Colors.red)),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final result = await provider.submit();
                      result.fold(
                        (err) => print(err),
                        (game) => Navigator.of(context).pop(),
                      );
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.blue),
                      foregroundColor: WidgetStateProperty.all(Colors.white),
                    ),
                    child: Text('Save'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class SnackbarWaidget extends StatelessWidget {
  const SnackbarWaidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("SNACKBAR!"),
          backgroundColor: const Color.fromARGB(255, 108, 90, 207),
      ),
         body: Center(
          child: ElevatedButton(
            onPressed: () {
              final snackBar = SnackBar(
                content: const Text('Hello! This is a SnackBar.'),
                action: SnackBarAction(
                  label: 'Undo',
                  onPressed: () {
                  },
                ),
              );

              // Show the SnackBar using ScaffoldMessenger
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            },
            child: const Text('Show SnackBar'),
          ),
        ),
    );
  }
}
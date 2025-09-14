import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/user_name.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});
  final TextEditingController controller = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    print("Entire widget is rebuild");
    return Scaffold(
      body: Column(
      children: [
          AppBar(
                title: 
                Consumer<Username>(
                  builder: (context, usernameProvider, _){
                      return Text('Hello,${usernameProvider.name}');
                      
            },  
          ),
                backgroundColor: const Color.fromARGB(255, 139, 88, 222),
        ),

      const SizedBox(height: 16.0),
        
            TextField(
                controller: controller,
                decoration: const InputDecoration(
                prefixIcon: Icon(Icons.email),
                hintText: 'Enter Your Name',
                ),
              ),

      const SizedBox(height: 16.0),

            TextButton(
                  onPressed: () {
                    // Update the provider's state
                    context.read<Username>().setName(controller.text);
                  },
                  child: const Text('I Have Entered My Name'),  
          ),
      ],
    ),
    );
  }  
}
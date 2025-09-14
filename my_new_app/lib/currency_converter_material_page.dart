import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ClassName extends StatefulWidget {
  const ClassName({super.key});

  @override
  _CurrencyConverter createState() => _CurrencyConverter();
}

class _CurrencyConverter extends State<ClassName> {
  double result = 0;
  final TextEditingController _controller = TextEditingController();

  void _convert() {
    setState(() {
      // Get the input from the TextField
      double inputAmount = double.tryParse(_controller.text) ?? 0;
      // Perform the conversion
      result = inputAmount * 278.44;
    });
  }

  @override
  Widget build(BuildContext context) {
    const OutlineInputBorder enabledBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(0)),
      borderSide: BorderSide(color: Colors.black, width: 2.0),
    );

    const OutlineInputBorder focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(0)),
      borderSide: BorderSide(color: Colors.blue, width: 3.0),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Currency Converter',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                style: const TextStyle(
                  color: Color.fromARGB(255, 15, 1, 1),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                decoration: const InputDecoration(
                  hintText: 'Please Enter the amount',
                  hintStyle: TextStyle(
                    color: Colors.grey,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  prefixIcon: Icon(
                    Icons.monetization_on_outlined,
                    color: Colors.white,
                  ),
                  enabledBorder: enabledBorder,
                  focusedBorder: focusedBorder,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: TextButton(
                onPressed: () {
                  if (kDebugMode) {
                    print('Button Clicked');
                  }
                  _convert();
                },
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0), // Square shape
                  ),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Convert'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                '$result',
                style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


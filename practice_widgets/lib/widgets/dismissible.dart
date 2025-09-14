import 'package:flutter/material.dart';

class DismissibleWidget extends StatefulWidget {
  const DismissibleWidget({super.key});

  @override
  State<DismissibleWidget> createState() => _DismissibleWidgetState();
}

class _DismissibleWidgetState extends State<DismissibleWidget> {
  List<int> nums = [1, 2, 3, 4, 5];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My APP",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 108, 90, 207),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: nums.length,
              itemBuilder: (context, index) {
                final num = nums[index];
                return Dismissible(
                  key: ValueKey(num), // Use ValueKey to uniquely identify each item
                  onDismissed: (direction) {
                    // Show different SnackBars based on swipe direction
                    if (direction == DismissDirection.startToEnd) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Item $num removed (startToEnd)"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Item $num removed (endToStart)"),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }

                    // Remove the item from the list and update the state
                    setState(() {
                      nums.removeAt(index);
                      
                    });
                  },
                  background: Container(color: Colors.red),
                  secondaryBackground: Container(color: Colors.green),
                  child: Card(
                    child: ListTile(
                      title: Text('$num'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

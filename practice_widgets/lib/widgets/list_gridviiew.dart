import 'package:flutter/material.dart';

class ListGridView extends StatefulWidget {
  const ListGridView({super.key});

  @override
ListGridViewState createState() => ListGridViewState();
}

// Keep the state class private by using an underscore
class ListGridViewState extends State<ListGridView> {
  final List<String> items = ['Apple', 'Banana', 'Orange'];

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
            child: ListView(
              children: const <Widget>[
                ListTile(
                  leading: Icon(Icons.map),
                  title: Text('Map'),
                ),
                ListTile(
                  leading: Icon(Icons.photo_album),
                  title: Text('Album'),
                ),
                ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('Phone'),
                ),
                SizedBox(height: 1),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.sentiment_dissatisfied),
                    title: Text('Feeling Mogged?'),
                    subtitle: Text('Custom icon expression.'),
                  ),
                ),
                Card(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Icon(Icons.sentiment_dissatisfied),
                      ),
                      Text("MOGGEDD!!!"),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.label),
                  title: Text(items[index]),
                );
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: items.length,
              gridDelegate:  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Number of items per row
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
          ),
          itemBuilder: (context,index){
            return Card(
              color: const Color.fromARGB(255, 108, 90, 207),
              child: Center(
                child: Text(
                  items[index],
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            );  
          },
          ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                items.add('New Item');
              });
            },
            child: const Text('Add Item'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

// DetailScreen shows more information about one item chosen by the user.
// The item is passed in through the constructor (navigation data passing).
class DetailScreen extends StatelessWidget {
  final dynamic item;

  const DetailScreen({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The app bar shows the title of the selected item.
      appBar: AppBar(
        title: Text(item['title']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title in bold text.
            Text(
              item['title'],
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            // Description of the selected item.
            Text(item['description']),
            SizedBox(height: 20),
            // Goes back to the previous screen (the list).
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back to List'),
            ),
          ],
        ),
      ),
    );
  }
}

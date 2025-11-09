import 'package:flutter/material.dart';

class Answer1 extends StatelessWidget {
  const Answer1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comment Thread'),
        shadowColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 201, 213, 223),
      ),
      body: PorflieCard(
        name: 'John Doe',
        message:
            'This is a sample comment main message. Flutter layout are fun!',
      ),
    );
  }
}

class PorflieCard extends StatelessWidget {
  final String name;
  final String message;

  const PorflieCard({super.key, required this.name, required this.message});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(15.0),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        width: 400,
        height: 250,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                    'https://www.example.com/path/to/profile/image.jpg',
                  ),
                  child: Text('A', style: TextStyle(fontSize: 24)),
                ),
                const SizedBox(width: 16.0),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0, bottom: 5),
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0, bottom: 20),
                        child: Text(
                          message,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              children: [
                IconButton(icon: const Icon(Icons.thumb_up), onPressed: () {}),
                Text('12'),
                IconButton(icon: const Icon(Icons.comment), onPressed: () {}),
                Text('reply'),
                const Spacer(),
                Text('1 hour ago'),
              ],
            ),
            Row(
              children: [
                Padding(padding: const EdgeInsets.only(left: 50.0)),
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Color.fromARGB(255, 81, 125, 255),
                  backgroundImage: NetworkImage(
                    'https://www.example.com/path/to/profile/image.jpg',
                  ),
                  child: Text(
                    'B',
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0, top: 5),
                      child: Text(
                        'Jane Smith',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 10.0,
                        bottom: 5,
                        top: 5,
                      ),
                      child: Text(
                        'I Agree!',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

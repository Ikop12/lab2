import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Лабораторная работа 2',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Лабораторная работа 2 - Оганесян Акоп Мушегович'), 
          backgroundColor: Colors.deepPurple,
          centerTitle: true,
        ),
        body: MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
   
  final List<Map<String, String>> images = [
    {
      'url': 'https://picsum.photos/id/100/200/300',
      'title': 'Море'
    },
    {
      'url': 'https://picsum.photos/id/101/200/300',
      'title': 'Горы'
    },
    {
      'url': 'https://picsum.photos/id/102/200/300',
      'title': 'Цветы'
    },
    {
      'url': 'https://picsum.photos/id/103/200/300',
      'title': 'Лес'
    },
    {
      'url': 'https://picsum.photos/id/104/200/300',
      'title': 'Город'
    },
    {
      'url': 'https://picsum.photos/id/105/200/300',
      'title': 'Небо'
    },
  ];

   MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        spacing: 16.0,
        runSpacing: 16.0,
        alignment: WrapAlignment.center,
        children: List.generate(6, (index) {
          return Container(
            width: 160,
            height: 200,
            margin: EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
              color: Colors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Изображение
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      images[index]['url']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback изображение если не загрузилось
                        return Container(
                          color: Colors.grey[200],
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.image, size: 40, color: Colors.grey[400]),
                                SizedBox(height: 8),
                                Text(
                                  'Изображение ${index + 1}',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                // Подпись
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
                  ),
                  child: Text(
                    images[index]['title']!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
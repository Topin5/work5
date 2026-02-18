import 'package:flutter/material.dart';
import 'book.dart';
import 'info_book.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: ListBook(),
    );
  }
}


class ListBook extends StatelessWidget {
  const ListBook({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Топовые книги'),),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index){
         final book = books[index];
         return ListTile(
          leading:
           Image.network(book.photo,
           width: 150,
           height: 150,),

          title: Text(book.title),
          subtitle: Text('описание ${book.description}'),
          trailing: Icon(Icons.arrow_forward_ios),
          onTap: (){
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => NewPage(book: book)));
          },
          
         );
        }
      ),
    );
  }
}

class NewPage extends StatelessWidget {

  final Book book;
  const NewPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text(book.title)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(book.photo, height: 200),
            ),
            SizedBox(height: 15),
            Text(
              book.title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              book.engTitle,
              style: TextStyle(color: Colors.purple)),
            SizedBox(height: 15),
            Text(book.description),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Icon(Icons.thumb_up),
                    Text('${book.likes}'),
                  ],
                ),
                 Column(
                  children: [
                    const Icon(Icons.thumb_down),
                    Text('${book.disLikes}'),
                  ],
                ),
                Column(
                  children: [
                    const Icon(Icons.menu_book),
                    Text('${book.pages} стр.'),
                  ],
                ),
                SizedBox(height: 15),
                Text('Рейтинг ${book.rating}',
                style: TextStyle(fontSize: 16),
                ),
              ],
            ),
              ],
            ),
        ),
    );
  }
}
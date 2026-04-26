// import 'package:flutter/material.dart';
// import 'package:news_app/models/news_model.dart';
// import 'package:news_app/widgets/news_app_bar_title.dart';

// class NewsView extends StatelessWidget {
//   const NewsView({super.key, required this.article});
//   final NewsModel article;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(backgroundColor: Colors.white, title: NewsAppBarTitle()),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: ListView(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(bottom: 20),
//                 child: Text(
//                   article.title,
//                   style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               ClipRRect(
//                 borderRadius: BorderRadiusGeometry.circular(8),
//                 child: article.imageUrl != null
//                     ? Image.network(
//                         article.imageUrl!,
//                         height: 270,
//                         fit: BoxFit.fill,
//                       )
//                     : Container(
//                         height: 270,
//                         decoration: BoxDecoration(color: Colors.amber),
//                         child: Center(
//                           child: Icon(
//                             Icons.image_not_supported,
//                             size: 50,
//                             color: Colors.brown,
//                           ),
//                         ),
//                       ),
//               ),

//               Padding(
//                 padding: const EdgeInsets.only(top: 10),
//                 child: Text(
//                   article.caption ?? '',
//                   style: TextStyle(fontSize: 15),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 10),
//                 child: Text(
//                   article.author ?? '',
//                   style: TextStyle(fontSize: 15),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(top: 10),
//                 child: Text(
//                   article.content ?? '',
//                   style: TextStyle(fontSize: 15),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class NewsAppBarTitle extends StatelessWidget {
  const NewsAppBarTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('News', style: TextStyle(fontWeight: FontWeight.bold)),
        Text(
          'Cloud',
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

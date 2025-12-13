import 'package:flutter/material.dart';

class ItemListView extends StatelessWidget {
  final Function(int index) onTap;
  final int index;

  const ItemListView({super.key, required this.onTap, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          InkWell(
              onTap: () {
                onTap(index);
              },
              child: Icon(Icons.eighteen_mp)
          ),
          SizedBox(width: 10),
          Text("Item 1"),
        ],
      ),
    );
  }
}

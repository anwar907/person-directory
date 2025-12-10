import 'package:flutter/material.dart';

class SekeletonWidget extends StatelessWidget {
  const SekeletonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .all(8.0),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: .circular(8),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Container(
                  width: double.infinity,
                  height: 16,
                  color: Colors.grey[300],
                ),
                SizedBox(height: 8),
                Container(width: 100, height: 14, color: Colors.grey[300]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

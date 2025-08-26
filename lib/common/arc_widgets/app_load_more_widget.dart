import 'package:flutter/material.dart';

class LoadMoreWidget extends StatelessWidget {
  const LoadMoreWidget({super.key, required this.loadMoreAction});
  final VoidCallback loadMoreAction;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loadMoreAction,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.refresh,
            color: Theme.of(context).primaryColor,
          ),
          const SizedBox(
            width: 5.0,
          ),
          Text(
            'tap_to_load_more',
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

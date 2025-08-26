import 'package:flutter/material.dart';
import 'package:audingo/resources/image_paths.dart';

import '../not_found.dart';
import 'generic_search_list.dart';

typedef TileBuilder<T> = Widget Function(
    BuildContext context, TileValueStrategy<T> value);

/// ATTENTION: ** Make sure to user types the implements equality operator ==
/// semi-customizable search list
/// you give it a list of items. could define
class SearchList<T> extends StatefulWidget {
  final Search<T> search;
  final T? currentSelected;
  final TileBuilder<T> tileBuilder;
  final List<T> items;

  const SearchList({
    super.key,
    required this.search,
    this.currentSelected,
    required this.tileBuilder,
    required this.items,
  });

  @override
  State<SearchList> createState() => _SearchListState<T>();
}

class _SearchListState<T> extends State<SearchList<T>> {
  final searchController = TextEditingController();
  T? selected;

  @override
  void initState() {
    selected = widget.currentSelected;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SearchBar(controller: searchController),
        GenericSearchList<T>(
          searchController: searchController,
          search: widget.search,
          itemBuilder: (ctx, item) => widget.tileBuilder(
              ctx, _TileValueGetter<T>(item, item == selected)),
          items: widget.items,
          notFound: const NotFound(),
        ),
      ],
    );
  }
}

abstract class TileValueStrategy<T> {
  T get value;

  bool get isSelected => false;
}

class _TileValueGetter<T> implements TileValueStrategy<T> {
  final T _value;
  final bool _isSelected;

  _TileValueGetter(this._value, this._isSelected);

  @override
  bool get isSelected => _isSelected;

  @override
  T get value => _value;
}

/// this tile is the placeholder of each item to view it
class SearchListTile<T> extends StatelessWidget
    implements TileValueStrategy<T> {
  final VoidCallback onPressed;

  /// widget presented at the beginning of the tile
  final Widget leading;

  /// the main content presented at the middle
  final Widget content;

  final TileValueStrategy<T> tileValue;

  const SearchListTile({
    super.key,
    required this.tileValue,
    required this.leading,
    required this.content,
    required this.onPressed,
  });

  @override
  T get value => tileValue.value;

  @override
  bool get isSelected => tileValue.isSelected;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)),
      onPressed: onPressed,
      child: Row(
        children: [
          leading,
          const SizedBox(width: 8),
          content,
          if (isSelected) Image.asset(ImagePaths.success, width: 20, height: 20)
        ],
      ),
    );
  }
}

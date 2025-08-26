import 'package:flutter/material.dart';

typedef ItemBuilder<T> = Widget Function(BuildContext context, T t);

/// define how to search based on the given [searchText], and the base [items]
typedef Search<T> = List<T>? Function(List<T> items, String searchText);

/// Simply a ListView listens on [searchController] changes and rebuild the screen
/// very customizable by the given arguments
/// pass the type of the [items] list to get it back in [itemBuilder],[search]
///
/// ```dart
/// GenericSearchList<String>();
/// ```
/// make your own search bar and pass the [searchController] to list on it's changes
///
/// for further customization make [searchController] internally as an private argument then add attribute to the
/// constructor
/// ```dart
/// Widget Function(TextEditingController searchController, void Function(String searchText) onChange) searchBar;
/// ```
class GenericSearchList<T> extends StatefulWidget {
  final List<T> items;
  final ItemBuilder<T> itemBuilder;
  final Widget notFound;
  final Search<T> search;
  final TextEditingController searchController;
  final bool shrinkWrap;
  final EdgeInsets? padding;

  const GenericSearchList({
    super.key,
    required this.items,
    required this.itemBuilder,
    required this.notFound,
    required this.search,
    required this.searchController,
    this.padding,
    this.shrinkWrap = false,
  });

  @override
  State<GenericSearchList> createState() => _GenericSearchListState<T>();
}

class _GenericSearchListState<T> extends State<GenericSearchList<T>> {
  List<T> searchResult = [];

  @override
  void initState() {
    searchResult = widget.items;
    widget.searchController.addListener(search);
    super.initState();
  }

  @override
  void dispose() {
    widget.searchController.removeListener(search);
    super.dispose();
  }

  void search() {
    setState(() {
      if (widget.searchController.text.isEmpty) {
        searchResult = widget.items;
      } else {
        searchResult =
            widget.search.call(widget.items, widget.searchController.text) ??
                [];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.searchController.text.isNotEmpty && searchResult.isEmpty
        ? Center(child: widget.notFound)
        : ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: widget.padding,
            itemCount: searchResult.length,
            shrinkWrap: widget.shrinkWrap,
            primary: widget.shrinkWrap,
            itemBuilder: (context, int i) =>
                widget.itemBuilder.call(context, searchResult[i]),
          );
  }
}

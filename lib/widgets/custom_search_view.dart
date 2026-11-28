import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CustomSearchView extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final VoidCallback? onSubmit;
  final String? hintText;
  final String? initialValue;
  final bool autoFocus;
  final TextInputAction textInputAction;
  final TextInputType keyboardType;

  const CustomSearchView({
    Key? key,
    this.onChanged,
    this.onClear,
    this.onSubmit,
    this.hintText,
    this.initialValue,
    this.autoFocus = false,
    this.textInputAction = TextInputAction.search,
    this.keyboardType = TextInputType.text,
  }) : super(key: key);

  @override
  State<CustomSearchView> createState() => _CustomSearchViewState();
}

class _CustomSearchViewState extends State<CustomSearchView> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _showClear = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _showClear = _controller.text.isNotEmpty;
    _controller.addListener(_onTextChanged);

    if (widget.autoFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusNode.requestFocus();
      });
    }
  }

  void _onTextChanged() {
    setState(() {
      _showClear = _controller.text.isNotEmpty;
    });
    widget.onChanged?.call(_controller.text);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 48, // abc_search_view_preferred_height from dimen
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.dividerColor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Search icon
          IconButton(
            icon: Icon(
              Icons.search,
              color: theme.iconTheme.color?.withOpacity(0.54),
              size: 24,
            ),
            onPressed: () => _focusNode.requestFocus(),
            padding: const EdgeInsets.only(left: 12, right: 8),
            constraints: const BoxConstraints(minWidth: 40, minHeight: 48),
            splashRadius: 24,
          ),
          // Search input
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: widget.hintText ?? 'Search',
                hintStyle: AppTextStyles.searchHint,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                isDense: true,
              ),
              style: AppTextStyles.searchTitle,
              textInputAction: widget.textInputAction,
              keyboardType: widget.keyboardType,
              onSubmitted: (_) => widget.onSubmit?.call(),
              onChanged: (_) => _onTextChanged(),
            ),
          ),
          // Clear button
          if (_showClear)
            IconButton(
              icon: Icon(
                Icons.clear,
                color: theme.iconTheme.color?.withOpacity(0.54),
                size: 24,
              ),
              onPressed: _clear,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              constraints: const BoxConstraints(minWidth: 40, minHeight: 48),
              splashRadius: 24,
            ),
          // Voice search icon
          IconButton(
            icon: Icon(
              Icons.mic,
              color: theme.iconTheme.color?.withOpacity(0.54),
              size: 24,
            ),
            onPressed: () {
              // TODO: Implement voice search
            },
            padding: const EdgeInsets.only(left: 8, right: 12),
            constraints: const BoxConstraints(minWidth: 40, minHeight: 48),
            splashRadius: 24,
          ),
        ],
      ),
    );
  }
}

class CustomSearchDelegate extends SearchDelegate<String> {
  final String initialQuery;
  final List<String> suggestions;
  final ValueChanged<String>? onResult;

  CustomSearchDelegate({
    this.initialQuery = '',
    this.suggestions = const [],
    this.onResult,
  }) : super(
          searchFieldLabel: 'Search',
          searchFieldStyle: AppTextStyles.searchTitle,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.search,
        ) {
    query = initialQuery;
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => query = '',
          tooltip: 'Clear query',
        ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ''),
      tooltip: 'Back',
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (onResult != null) {
      onResult!(query);
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            'Results for: "$query"',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ],
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final filteredSuggestions = suggestions
        .where((s) => s.toLowerCase().contains(query.toLowerCase()))
        .toList();

    if (filteredSuggestions.isEmpty && query.isNotEmpty) {
      return ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.search),
            title: Text('Search for "$query"'),
            onTap: () {
              query = query;
              showResults(context);
            },
          ),
        ],
      );
    }

    return ListView(
      children: [
        ...filteredSuggestions.map((s) => ListTile(
              leading: const Icon(Icons.history),
              title: Text(s),
              onTap: () => query = s,
            )),
        if (query.isNotEmpty)
          ListTile(
            leading: const Icon(Icons.search),
            title: Text('Search for "$query"'),
            onTap: () => showResults(context),
          ),
      ],
    );
  }
}

class SearchViewDemo extends StatefulWidget {
  const SearchViewDemo({Key? key}) : super(key: key);

  @override
  State<SearchViewDemo> createState() => _SearchViewDemoState();
}

class _SearchViewDemoState extends State<SearchViewDemo> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSearchView(
          hintText: 'Search...',
          initialValue: _searchQuery,
          onChanged: (value) => setState(() => _searchQuery = value),
          onClear: () => setState(() => _searchQuery = ''),
          onSubmit: () {
            // Handle search submit
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Searching for: $_searchQuery')),
            );
          },
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () {
            showSearch(
              context: context,
              delegate: CustomSearchDelegate(
                initialQuery: _searchQuery,
                suggestions: ['Flutter', 'Dart', 'Android', 'iOS', 'Material Design'],
                onResult: (result) => setState(() => _searchQuery = result),
              ),
            );
          },
          icon: const Icon(Icons.search),
          label: const Text('Open Search Dialog'),
        ),
      ],
    );
  }
}
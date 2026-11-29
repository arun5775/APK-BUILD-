import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'theme/app_theme.dart';
import 'widgets/custom_search_view.dart';
import 'widgets/animated_checkbox.dart';
import 'widgets/animated_radio.dart';
import 'widgets/preference_item.dart';
import 'widgets/custom_tooltip.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  _enableWakelock();
  runApp(const MyApp());
}

Future<void> _enableWakelock() async {
  try {
    await WakelockPlus.enable();
  } catch (e) {
    // Wakelock not supported on this platform, continue without it
    debugPrint('Wakelock not available: $e');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TKG Futuristic AI Mixed',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('en', 'GB'),
        Locale('es', 'ES'),
        Locale('fr', 'FR'),
        Locale('de', 'DE'),
        Locale('it', 'IT'),
        Locale('pt', 'BR'),
        Locale('ru', 'RU'),
        Locale('ja', 'JP'),
        Locale('ko', 'KR'),
        Locale('zh', 'CN'),
        Locale('ar', 'SA'),
        Locale('hi', 'IN'),
      ],
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _checkboxValue = false;
  bool _radioValue = false;
  bool _switchValue = false;
  String _searchQuery = '';
  String _dropdownValue = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TKG Futuristic AI Mixed'),
        actions: [
          CustomTooltip(
            message: 'Search',
            child: IconButton(
              icon: const Icon(Icons.search),
              onPressed: _showSearch,
            ),
          ),
          CustomTooltip(
            message: 'Settings',
            child: IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Search View Demo
          CustomTooltip(
            message: 'Custom search with animations',
            child: CustomSearchView(
              hintText: 'Search...',
              initialValue: _searchQuery,
              onChanged: (value) => setState(() => _searchQuery = value),
              onClear: () => setState(() => _searchQuery = ''),
              onSubmit: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Searching for: $_searchQuery')),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // Animated Checkbox
          CustomTooltip(
            message: 'Animated Material Checkbox (166ms morph)',
            child: PreferenceItem(
              title: 'Enable Feature',
              subtitle: 'Toggle with smooth box-to-checkmark animation',
              trailing: AnimatedCheckbox(
                value: _checkboxValue,
                onChanged: (v) => setState(() => _checkboxValue = v),
              ),
            ),
          ),

          // Animated Radio
          CustomTooltip(
            message: 'Animated Material Radio (333ms ring+dot)',
            child: PreferenceItem(
              title: 'Select Option',
              subtitle: 'Radio with morphing ring and dot animation',
              trailing: AnimatedRadio(
                value: _radioValue,
                onChanged: (v) => setState(() => _radioValue = v),
              ),
            ),
          ),

          // Switch
          CustomTooltip(
            message: 'Material Switch with ripple',
            child: PreferenceItem(
              title: 'Dark Mode',
              subtitle: 'Toggle dark/light theme',
              trailing: Switch(
                value: _switchValue,
                onChanged: (v) => setState(() => _switchValue = v),
              ),
            ),
          ),

          // Dropdown
          CustomTooltip(
            message: 'Dropdown preference',
            child: PreferenceItem(
              title: 'Sort Order',
              subtitle: 'Choose how items are sorted',
              trailing: DropdownButton<String>(
                value: _dropdownValue,
                items: ['Option 1', 'Option 2', 'Option 3']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _dropdownValue = v!),
                underline: const SizedBox(),
              ),
            ),
          ),

          const SizedBox(height: 16),
          const Divider(),

          // Settings-style preferences
          PreferenceSection(
            title: 'Account',
            children: [
              PreferenceItem(
                title: 'Account Settings',
                subtitle: 'Manage your account preferences',
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.person,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _navigateToSettings('Account'),
              ),
              PreferenceItem(
                title: 'Notifications',
                subtitle: 'Configure notification preferences',
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.notifications,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _navigateToSettings('Notifications'),
              ),
              SwitchPreference(
                title: 'Email Notifications',
                subtitle: 'Receive updates via email',
                value: true,
                onChanged: (v) {},
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.email,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          PreferenceSection(
            title: 'Appearance',
            children: [
              SwitchPreference(
                title: 'Dark Theme',
                subtitle: 'Use dark mode',
                value: _switchValue,
                onChanged: (v) => setState(() => _switchValue = v),
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.dark_mode,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              PreferenceItem(
                title: 'Font Size',
                subtitle: 'Adjust text size',
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.format_size,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                trailing: DropdownButton<String>(
                  value: 'Medium',
                  items: ['Small', 'Medium', 'Large']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) {},
                  underline: const SizedBox(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          PreferenceSection(
            title: 'Advanced',
            children: [
              CheckboxPreference(
                title: 'Developer Mode',
                subtitle: 'Enable advanced features',
                value: false,
                onChanged: (v) {},
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.developer_mode,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              PreferenceItem(
                title: 'Clear Cache',
                subtitle: 'Free up storage space',
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.cleaning_services,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showClearCacheDialog(),
              ),
              PreferenceItem(
                title: 'About',
                subtitle: 'Version 1.0.0',
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.info,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showAboutDialog(),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: CustomTooltip(
        message: 'Add new item',
        child: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  void _showSearch() {
    showSearch(
      context: context,
      delegate: CustomSearchDelegate(
        initialQuery: _searchQuery,
        suggestions: [
          'Flutter',
          'Dart',
          'Android',
          'iOS',
          'Material Design',
          'Widgets',
          'Animations',
          'Custom Painters',
          'Shaders',
        ],
        onResult: (result) => setState(() => _searchQuery = result),
      ),
    );
  }

  void _navigateToSettings(String section) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Opening $section settings...')),
    );
  }

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Cache'),
        content: const Text('This will free up storage space. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Cache cleared!')),
              );
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'TKG Futuristic AI Mixed',
      applicationVersion: '1.0.0',
      applicationIcon: const FlutterLogo(size: 48),
      children: [
        const Text('A Flutter replica of the original TKG app.'),
        const SizedBox(height: 16),
        const Text('Built with Flutter & Material Design 3'),
      ],
    );
  }
}
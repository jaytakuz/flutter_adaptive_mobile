import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AdaptiveWorkshopApp());
}

class AdaptiveWorkshopApp extends StatelessWidget {
  const AdaptiveWorkshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Adaptive Workshop',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const AdaptiveMainScreen(),
    );
  }
}

class AdaptiveMainScreen extends StatefulWidget {
  const AdaptiveMainScreen({super.key});

  @override
  State<AdaptiveMainScreen> createState() => _AdaptiveMainScreenState();
}

class _AdaptiveMainScreenState extends State<AdaptiveMainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() => _selectedIndex = index);
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Components'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings),
                      label: Text('Settings'),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),
                Expanded(
                  child: _buildContent(_selectedIndex),
                ),
              ],
            ),
          );
        } else {
          return Scaffold(
            body: _buildContent(_selectedIndex),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() => _selectedIndex = index);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Components',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: 'Settings',
                ),
              ],
            ),
          );
        }
      },
    );
  }

  Widget _buildContent(int index) {
    if (index == 0) {
      return const AdaptiveDemoPage();
    }
    return const Center(child: Text("Settings Page"));
  }
}

class AdaptiveDemoPage extends StatefulWidget {
  const AdaptiveDemoPage({super.key});

  @override
  State<AdaptiveDemoPage> createState() => _AdaptiveDemoPageState();
}

class _AdaptiveDemoPageState extends State<AdaptiveDemoPage> {
  bool isSwitchOn = false;
  bool isChecked = false;
  double sliderValue = 50;
  bool isLoading = false;
  int? radioValue = 0;

  Future<void> _refresh() async {
    setState(() => isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => isLoading = false);
  }

  void _showAdaptiveDialog() {
    showAdaptiveDialog(
      context: context,
      builder:
          (context) => AlertDialog.adaptive(
            title: const Text("Reset Settings"),
            content: const Text("This will reset all components to their default values. Proceed?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    isSwitchOn = false;
                    isChecked = false;
                    sliderValue = 50;
                    radioValue = 0;
                  });
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text("Reset"),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Adaptive Components"),
        actions: [
          IconButton(
            icon: Icon(defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.macOS 
                ? Icons.refresh 
                : Icons.refresh), // Use appropriate icons for platform if needed
            onPressed: _showAdaptiveDialog,
          ),
        ],
      ),
      body: RefreshIndicator.adaptive(
        onRefresh: _refresh,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _buildSectionTitle("1. Loading Indicators"),
            const SizedBox(height: 12),
            if (isLoading)
              const Center(child: CircularProgressIndicator.adaptive())
            else
              const Center(child: Text("Pull down to trigger adaptive refresh")),
            
            const Divider(height: 48),
            _buildSectionTitle("2. Selection Controls"),
            
            SwitchListTile.adaptive(
              title: const Text("Adaptive Switch"),
              value: isSwitchOn,
              onChanged: (value) => setState(() => isSwitchOn = value),
            ),
            
            CheckboxListTile.adaptive(
              title: const Text("Adaptive Checkbox"),
              value: isChecked,
              onChanged: (value) => setState(() => isChecked = value ?? false),
            ),
            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text("Adaptive Radio:"),
            ),
            Row(
              children: [
                Radio<int>.adaptive(
                  value: 0,
                  groupValue: radioValue,
                  onChanged: (val) => setState(() => radioValue = val),
                ),
                const Text("Option 1"),
                Radio<int>.adaptive(
                  value: 1,
                  groupValue: radioValue,
                  onChanged: (val) => setState(() => radioValue = val),
                ),
                const Text("Option 2"),
              ],
            ),

            const Divider(height: 48),
            _buildSectionTitle("3. Adaptive Slider"),
            Slider.adaptive(
              value: sliderValue,
              min: 0,
              max: 100,
              divisions: 10,
              label: sliderValue.round().toString(),
              onChanged: (value) => setState(() => sliderValue = value),
            ),

            const Divider(height: 48),
            _buildSectionTitle("4. Action Buttons"),
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.macOS 
                      ? Icons.ios_share 
                      : Icons.share),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                ),
                FilledButton.icon(
                  onPressed: _showAdaptiveDialog,
                  icon: const Icon(Icons.warning_amber),
                  label: const Text("Open Dialog"),
                ),
              ],
            ),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:notesmedia/features/home/providers/home_provider.dart';
import 'package:notesmedia/features/home/widget/bcabtech_home_page.dart';
import 'package:notesmedia/features/home/widget/better_human_section.dart';
import 'package:notesmedia/features/home/widget/home_header.dart';
import 'package:notesmedia/features/home/widget/jee_home_page.dart';
import 'package:notesmedia/features/home/widget/preference_dialog.dart';
import 'package:notesmedia/features/home/widget/ras_home_page.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: const _HomeContentView(),
    );
  }
}

class _HomeContentView extends StatefulWidget {
  const _HomeContentView();

  @override
  State<_HomeContentView> createState() => _HomeContentViewState();
}

class _HomeContentViewState extends State<_HomeContentView> {
  String? _lastCheckedPreference;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final currentPreference =
        Provider.of<PreferenceProvider>(context).userPreference;
    if (currentPreference != _lastCheckedPreference) {
      setState(() {
        _lastCheckedPreference = currentPreference;
      });

      if (currentPreference.isEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _showPreferenceDialog(context);
          }
        });
      }
    }
  }

  Future<void> _showPreferenceDialog(BuildContext context) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PreferenceDialog(
          onPreferenceSaved: () {
            // This callback can be used to refresh state if needed.
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeHeader(),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const BetterHumanSection(),
                const SizedBox(height: 30),
                _buildPreferenceBody(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferenceBody() {
    final preference = Provider.of<PreferenceProvider>(context).userPreference;
    if (preference.isEmpty) {
      return Center(
        child: Column(
          children: [
            const Text("Please select a preference to see your courses."),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _showPreferenceDialog(context),
              child: const Text("Select Preference"),
            )
          ],
        ),
      );
    }

    switch (preference) {
      case 'B.C.A':
      case 'B.Tech':
        return const BcaBTechHomePage();
      case 'JEE Main':
      case 'JEE Advance':
        return const JeeHomePage();
      case 'RAS':
      case 'SSC':
        return const RasHomePage();
      default:
        return const Center(
          child: Text(
              "Content for your selection is coming soon!"),
        );
    }
  }
}

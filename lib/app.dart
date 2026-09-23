import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/team_dashboard/screens/team_dashboard_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reside Dashboard',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const TeamDashboardScreen(),
    );
  }
}

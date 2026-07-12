import 'package:alu_launchlink/firebase_options.dart';
import 'package:alu_launchlink/providers/application_provider.dart';
import 'package:alu_launchlink/providers/auth_provider.dart';
import 'package:alu_launchlink/providers/opportunity_provider.dart';
import 'package:alu_launchlink/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const ALULaunchLinkApp());
}

class ALULaunchLinkApp extends StatelessWidget {
  const ALULaunchLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppAuthProvider()),
        ChangeNotifierProvider(create: (_) => OpportunityProvider()),
        ChangeNotifierProvider(create: (_) => ApplicationProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'ALU LaunchLink',
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0F1020),
          textTheme: GoogleFonts.poppinsTextTheme(
            ThemeData.dark().textTheme,
          ),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF8B5CF6),
            brightness: Brightness.dark,
          ),

          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0F1020),
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: false,
            surfaceTintColor: Colors.transparent,
          ),

          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFF1F2037),
            labelStyle: const TextStyle(color: Color(0xFFB8B8CC)),
            hintStyle: const TextStyle(color: Color(0xFF8F90A6)),
            prefixIconColor: const Color(0xFFB8B8CC),
            suffixIconColor: const Color(0xFF8B5CF6),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFF2E3050)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFF2E3050)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(
                color: Color(0xFF8B5CF6),
                width: 1.5,
              ),
            ),
          ),

          cardTheme: CardThemeData(
            color: const Color(0xFF1F2037),
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          navigationBarTheme: NavigationBarThemeData(
            height: 72,
            backgroundColor: const Color(0xFF0B0C18),
            surfaceTintColor: Colors.transparent,
            shadowColor: Colors.transparent,
            indicatorColor: const Color(0xFF2A2445),
            iconTheme: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const IconThemeData(
                  color: Color(0xFF8B5CF6),
                  size: 26,
                );
              }

              return const IconThemeData(
                color: Color(0xFFB8B8CC),
                size: 24,
              );
            }),
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                );
              }

              return const TextStyle(
                color: Color(0xFFB8B8CC),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              );
            }),
          ),

          chipTheme: ChipThemeData(
            backgroundColor: const Color(0xFF2A2445),
            selectedColor: const Color(0xFF8B5CF6),
            disabledColor: const Color(0xFF1F2037),
            labelStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
            secondaryLabelStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),

          snackBarTheme: SnackBarThemeData(
            backgroundColor: const Color(0xFF1F2037),
            contentTextStyle: const TextStyle(color: Colors.white),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
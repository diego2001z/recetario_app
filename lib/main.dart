import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'providers/favorites_provider.dart';
import 'screens/home_screen.dart';

void main() => runApp(
      ChangeNotifierProvider(
        create: (_) => FavoritesProvider()..load(),
        child: const RecetarioApp(),
      ),
    );

class RecetarioApp extends StatelessWidget {
  const RecetarioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recetario',
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}
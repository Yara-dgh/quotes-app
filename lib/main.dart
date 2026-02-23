import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme.dart';
import 'models/quote.dart';
import 'screens/favorites_page.dart';
import 'screens/settings_page.dart'; 
void main() {
  runApp(const DailyQuotesApp());
}


class DailyQuotesApp extends StatefulWidget {
  const DailyQuotesApp({super.key});

  @override
  State<DailyQuotesApp> createState() => _DailyQuotesAppState();
}

class _DailyQuotesAppState extends State<DailyQuotesApp> {
  bool isDarkMode = false;

  void toggleTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daily Quotes',
      theme: isDarkMode ? darkTheme : lightTheme,
      home: HomePage(toggleTheme: toggleTheme, isDarkMode: isDarkMode),
    );
  }
}
class HomePage extends StatefulWidget {
  final Function(bool) toggleTheme;
  final bool isDarkMode;
  const HomePage({super.key, required this.toggleTheme, required this.isDarkMode});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Quote currentQuote = quotes[0];
  int _selectedIndex = 0;

  void getRandomQuote() {
    setState(() {
      quotes.shuffle();
      currentQuote = quotes.first;
    });
  }

  void addToFavorites(Quote quote) {
    if (!favorites.contains(quote)) {
      setState(() {
        favorites.add(quote);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تمت الإضافة إلى المفضلة!")),
      );
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FavoritesPage()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SettingsPage(
            toggleTheme: widget.toggleTheme,
            isDarkMode: widget.isDarkMode,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: widget.isDarkMode
              ? const LinearGradient(
                  colors: [Color(0xFF2C2C54), Color(0xFF1B1B2F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ): const LinearGradient(
                  colors: [Color(0xFFa18cd1), Color(0xFFfbc2eb)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: Column(
                  key: ValueKey<String>(currentQuote.text),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 6,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Text(
                              currentQuote.text,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.lora(
                                  fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "- ${currentQuote.author}",
                              style: GoogleFonts.montserrat(fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                   
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: getRandomQuote,
                          icon: const Icon(Icons.shuffle),
                          label: const Text("Next"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                widget.isDarkMode ? Colors.deepPurple : Colors.purple,
                          ),
                        ),
                        const SizedBox(width: 20),
                        ElevatedButton.icon(
                          onPressed: () => addToFavorites(currentQuote),
                          icon: const Icon(Icons.favorite),
                          label: const Text("Favorite"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      // ==================== Bottom Navigation ====================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: widget.isDarkMode ? Colors.deepPurple : Colors.purple,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}


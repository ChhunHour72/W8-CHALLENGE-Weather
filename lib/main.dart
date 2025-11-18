import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SeasonsApp(),
  ),
);

class SeasonsApp extends StatelessWidget {
  const SeasonsApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SEASONS'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SeasonCard(countryName: 'FRANCE'),
            SeasonCard(countryName: 'CAMBODIA'),
          ],
        ),
      ),
    );
  }
}

class SeasonCard extends StatefulWidget {
  const SeasonCard({
    super.key,
    required this.countryName,
  });

  final String countryName;

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  int currentSeasonIndex = 0;

  final List<String> seasons = ['Spring', 'Summer', 'Autumn', 'Winter'];

  String get imagePath => 'assets/${seasons[currentSeasonIndex].toLowerCase()}.png';

  String get currentSeason => seasons[currentSeasonIndex];

  void changeSeason() {
    setState(() {
      currentSeasonIndex = (currentSeasonIndex + 1) % seasons.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: changeSeason,
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              widget.countryName,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 10),
            Image.asset(
              imagePath,
              width: 100,
              height: 100,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey[200],
                  child: Center(
                    child: Text(
                      seasons[currentSeasonIndex],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            Text(
              currentSeason,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
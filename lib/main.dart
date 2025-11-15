import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';

void main() {
  runApp(const MyApp());
}

// Menggunakan StatefulWidget karena state (hitungan) akan berubah
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // ValueNotifier untuk mengontrol nilai circular progress bar
  late ValueNotifier<double> _valueNotifier;
  // State untuk menyimpan nilai hitungan tasbih
  late double counter;

  // initState() dipanggil sekali saat state pertama kali dibuat
  @override
  void initState() {
    super.initState();
    // Inisialisasi nilai awal state
    _valueNotifier = ValueNotifier(0.0);
    counter = 0.0;
  }

  // dispose() dipanggil saat state object dihapus permanen
  @override
  void dispose() {
    _valueNotifier
        .dispose(); // Membersihkan notifier untuk mencegah memory leak
    super.dispose();
  }

  // Method untuk menambah hitungan
  void incrementCounter() {
    setState(() {
      // Hitungan berhenti di 33
      if (counter < 33) {
        counter++;
        // Update nilai progress bar (nilai/maksimal * 100)
        _valueNotifier.value = (counter / 33) * 100;
      }
    });
  }

  // Method untuk mereset hitungan
  void resetCounter() {
    setState(() {
      counter = 0.0;
      _valueNotifier.value = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Membuat status bar transparan
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 119, 210, 145),
        ),
        useMaterial3: true,
      ),
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 119, 210, 145),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Menampilkan hitungan saat ini di atas progress bar
                Text(
                  '${(counter.round())}',
                  style: const TextStyle(
                    fontSize: 50,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                // Widget Circular Progress Bar
                SimpleCircularProgressBar(
                  progressColors: const [Colors.white],
                  backColor: Colors.white.withOpacity(0.4),
                  size: 300,
                  progressStrokeWidth: 20,
                  backStrokeWidth: 10,
                  mergeMode: true,
                  maxValue: 100,
                  animationDuration: 0,
                  valueNotifier: _valueNotifier,
                  onGetText: (value) {
                    // Teks besar di tengah progress bar
                    return Text(
                      '${counter.toInt()}',
                      style: const TextStyle(
                        fontSize: 150,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 50),
                // Tombol utama untuk menambah hitungan
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(50)),
                  child: InkWell(
                    onTap: incrementCounter,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(color: Colors.white),
                      child: const Icon(
                        Icons.fingerprint,
                        size: 125,
                        color: Color.fromARGB(255, 119, 210, 145),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Tombol reset
        floatingActionButton: FloatingActionButton(
          onPressed: resetCounter,
          child: const Icon(Icons.refresh_outlined),
        ),
      ),
    );
  }
}

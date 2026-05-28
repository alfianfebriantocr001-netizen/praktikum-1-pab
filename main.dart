import 'package:flutter/material.dart';

void main() {
  runApp(const HealthHubApp());
}

class HealthHubApp extends StatelessWidget {
  const HealthHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HealthHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5BB8F5),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {
      'label': 'Dokter Umum',
      'icon': Icons.medical_services_outlined
    },
    {
      'label': 'Dokter Gigi',
      'icon': Icons.mood_outlined
    },
    {
      'label': 'Dokter Anak',
      'icon': Icons.child_care_outlined
    },
    {
      'label': 'Dokter Hewan',
      'icon': Icons.pets_outlined
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(
          color: Colors.black87,
        ),
        title: const Text(
          'HealthHub',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            ClipRRect(
              borderRadius:
                  BorderRadius.circular(14),

              child: Stack(
                children: [

                  Container(
                    height: 150,
                    width: double.infinity,

                    decoration:
                        const BoxDecoration(
                      image:
                          DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1584820927498-cfe5211fd8bf?w=800',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Container(
                    height: 150,

                    decoration:
                        BoxDecoration(
                      gradient:
                          LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.55),
                          Colors.transparent,
                        ],

                        begin:
                            Alignment.centerLeft,

                        end:
                            Alignment.centerRight,
                      ),
                    ),
                  ),

                  const Positioned(
                    left: 16,
                    top: 40,

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          'HealthHub:',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          'Your health partner',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            ...categories.map(
              (cat) => Padding(
                padding:
                    const EdgeInsets.only(
                        bottom: 12),

                child: _CategoryButton(
                  label: cat['label'],
                  icon: cat['icon'],

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                            DoctorDetailScreen(
                          category:
                              cat['label'],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _CategoryButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: double.infinity,

        padding:
            const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),

        decoration: BoxDecoration(
          color:
              const Color(0xFFD6EEFF),

          borderRadius:
              BorderRadius.circular(12),
        ),

        child: Row(
          children: [

            Icon(
              icon,
              color:
                  const Color(0xFF3A9AD9),
              size: 22,
            ),

            const SizedBox(width: 14),

            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight:
                    FontWeight.w500,
                color:
                    Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorDetailScreen extends StatefulWidget {

  final String category;

  const DoctorDetailScreen({
    super.key,
    required this.category,
  });

  @override
  State<DoctorDetailScreen> createState() =>
      _DoctorDetailScreenState();
}

class _DoctorDetailScreenState
    extends State<DoctorDetailScreen> {

  bool isFavorite = false;

  void _showConfirmationDialog() {

    showDialog(
      context: context,

      builder: (context) =>
          AlertDialog(

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(16),
        ),

        contentPadding:
            const EdgeInsets.fromLTRB(
                24,20,24,16),

        content: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [

            Container(
              padding:
                  const EdgeInsets.all(12),

              decoration:
                  BoxDecoration(
                color:
                    const Color(
                        0xFFD6EEFF),

                borderRadius:
                    BorderRadius.circular(50),
              ),

              child: const Icon(
                Icons.calendar_month_outlined,
                color: Color(0xFF3A9AD9),
                size: 32,
              ),
            ),

            const SizedBox(height:14),

            const Text(
              'Konfirmasi Janji Temu',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize:16,
              ),
            ),

            const SizedBox(height:8),

            const Text(
              'Ingin menjadwalkan konsultasi dengan dr. Ahmad Hidayat?',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height:20),

            Row(
              children:[

                Expanded(
                  child: OutlinedButton(
                    onPressed: (){
                      Navigator.pop(context);
                    },

                    child:
                    const Text("Batal"),
                  ),
                ),

                const SizedBox(width:12),

                Expanded(
                  child: ElevatedButton(

                    onPressed:(){

                      Navigator.pop(context);

                      ScaffoldMessenger.of(context)
                          .showSnackBar(

                        const SnackBar(
                          content: Text(
                            "Janji temu berhasil dibuat!",
                          ),
                        ),
                      );
                    },

                    child:
                    const Text(
                      "OK",
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(),

      body: Column(

        children:[

          Expanded(

            child:
            SingleChildScrollView(

              child:
              Column(

                children:[

                  SizedBox(

                    width:
                    double.infinity,

                    height:240,

                    child:
                    Image.network(

                      'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=800',

                      fit:
                      BoxFit.cover,
                    ),
                  ),

                  Padding(

                    padding:
                    const EdgeInsets.all(18),

                    child:
                    Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children:[

                        Row(

                          children:[

                            Expanded(

                              child:
                              Column(

                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children:[

                                  const Text(
                                    "dr. Ahmad Hidayat",
                                    style:
                                    TextStyle(
                                      fontWeight:
                                      FontWeight.bold,
                                      fontSize:20,
                                    ),
                                  ),

                                  Text(
                                    widget.category,
                                  )
                                ],
                              ),
                            ),

                            GestureDetector(

                              onTap:(){

                                setState(() {

                                  isFavorite =
                                  !isFavorite;

                                });
                              },

                              child: Icon(

                                isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,

                                color:
                                Colors.red,
                              ),
                            )
                          ],
                        ),

                        const SizedBox(height:20),

                        const Text(
                          "JADWAL PRAKTIK",
                        ),

                        const Text(
                          "Senin - Jumat, 08.00 - 17.00",
                        ),

                        const SizedBox(height:20),

                        const Text(
                          "BIOGRAFI SINGKAT",
                        ),

                        const Text(
                          "Dokter spesialis anak dengan pengalaman lebih dari 10 tahun.",
                        ),

                        const SizedBox(height:20),

                        Row(

                          children:[

                            ...List.generate(
                              4,
                              (_) => const Icon(
                                Icons.star,
                                color: Colors.amber,
                              ),
                            ),

                            const Icon(
                              Icons.star_half,
                              color:
                              Colors.amber,
                            ),

                            const SizedBox(width:8),

                            const Text(
                              "4.5",
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),

          Padding(

            padding:
            const EdgeInsets.fromLTRB(
              18,
              8,
              18,
              28,
            ),

            child:
            SizedBox(

              width:
              double.infinity,

              height:52,

              child:
              ElevatedButton(

                onPressed:
                _showConfirmationDialog,

                child:
                const Text(
                  "Buat Janji Temu",
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
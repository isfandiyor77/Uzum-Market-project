import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uzum_market_project/src/features/home/provider/home_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

 List<String> categories = [
      'Elektronika'  
      'Maishiy texnika'  
      'Kiyim'  
      'Poyabzallar'  
      'Aksessuarlar'  
      'Go‘zallik va parvarish'  
      'Salomatlik'  
    ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeProvider(),
      child: Builder(
        builder: (context) {
          final homeWachtProvider = context.watch<HomeProvider>();
          final homeReadProvider = context.read<HomeProvider>();
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        // Uzum Market Logo (SVG o'rniga SizedBox)
                        SizedBox(
                          width: 215,
                          height: 32,
                          child: Placeholder(), // Keyinchalik SvgPicture.asset(...) qo'yasiz
                        ),
                        SizedBox(width: 24),

                        // Katalog tugmasi
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: SizedBox(
                            width: 20,
                            height: 20,
                            child: Icon(
                              Icons.layers_outlined,
                              color: Color(0xFF7000FF),
                              size: 20,
                            ),
                          ),
                          label: Text(
                            'Katalog',
                            style: TextStyle(
                              color: Color(0xFF7000FF),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFF0F0FF),
                            elevation: 0,
                            minimumSize: Size(120, 40),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),

                        // Oddiy TextField (Qidiruv)
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Mahsulotlar va turkumlar izlash',
                                hintStyle: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 14,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                            
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 24),

                        // Kirish, Saralangan, Savat
                      ],
                    ),
                    SizedBox(height: 16),

                    // 2. Pastki qator: Kategoriyalar
                    Row(
                      children: [
                        // Muddatli to'lov (SVG ikonkasi o'rniga SizedBox)
                        Row(
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: Placeholder(), // Muddatli to'lov SVG joyi
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Muddatli to'lov",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 16),

                        // Qolgan kategoriyalar ro'yxati
                        Row(
                          children: [
                            Text(categories.toString()),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

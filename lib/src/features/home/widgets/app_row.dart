import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppRow extends StatelessWidget {
  const AppRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
                      children: [
                        SvgPicture.asset('assets/icons/uzum.svg'),
                        SizedBox(width: 15),
                        Text(
                          'Uzum Market',
                          style: TextStyle(
                            color: Color(0xFF7000FF),
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                        SizedBox(width: 15),
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Color(0xFF7000FF).withAlpha(50),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.layers_outlined,
                                color: Color(0xFF7000FF),
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Katalog',
                                style: TextStyle(
                                  color: Color(0xFF7000FF),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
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
                        SvgPicture.asset('assets/icons/person.svg'),
                        Text('Kirish'),
                        SizedBox(width: 15),
                        SvgPicture.asset('assets/icons/like.svg'),
                        Text('Saralangan'),
                        SizedBox(width: 15),
                        SvgPicture.asset('assets/icons/savat.svg'),
                        Text('Savat'),
                      ],
                    );
  }
}
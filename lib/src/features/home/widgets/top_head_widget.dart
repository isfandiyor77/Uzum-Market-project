import 'package:flutter/material.dart';
import 'package:uzum_market_project/src/features/home/provider/home_provider.dart';

class TopHeadWidget extends StatelessWidget {
  const new({super.key, required this.homeProvider});

  final HomeProvider homeProvider;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset('assets/images/unoin.png'),
        SizedBox(width: 6),
        Text(
          "Muddatli to'lov",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        SizedBox(width: 16),
        Expanded(
          child: SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: homeProvider.categories.length,
              itemBuilder: (context, index) => TextButton(
                style: TextButton.styleFrom(
                overlayColor: Colors.transparent,
                splashFactory: NoSplash.splashFactory,
              ),
                onPressed: () {
                  homeProvider.tf(index);
                },
                child: Text(
                  homeProvider.categories.isNotEmpty
                      ? homeProvider.categories[index]
                            .replaceAll('[', '')
                            .replaceAll(']', '')
                            .trim()
                      : '',
                  style: TextStyle(
                    color:
                        homeProvider.bosildimi == true &&
                            homeProvider.tallangan == index
                        ? Colors.black
                        : Colors.grey,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:uzum_market_project/src/core/utils/device_type.dart';
import 'package:uzum_market_project/src/features/home/provider/home_provider.dart';
import 'package:uzum_market_project/src/features/home/widgets/ad_widget.dart';
import 'package:uzum_market_project/src/features/home/widgets/app_row.dart';
import 'package:uzum_market_project/src/features/home/widgets/product_widget.dart';
import 'package:uzum_market_project/src/features/home/widgets/top_head_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeProvider()..getUzumMarketPr(),
      child: Builder(
        builder: (context) {
          final hometWatchProvider = context.watch<HomeProvider>();
          final homeReadProvider = context.read<HomeProvider>();
          return Scaffold(
            body: SingleChildScrollView(
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal:
                        checkDevice(MediaQuery.sizeOf(context).width) ==
                            DeviceType.desktop
                        ? 130
                        : 20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppRow(),
                      SizedBox(height: 16),
                      checkDevice(MediaQuery.sizeOf(context).width) ==
                              DeviceType.desktop
                          ? TopHeadWidget(homeProvider: hometWatchProvider)
                          : SizedBox(),
                      SizedBox(height: 20),
                      AdWidget(),
                      SizedBox(height: 20),
                      SizedBox(
                        child: Builder(
                          builder: (context) {
                            final status = context.watch<HomeProvider>().status;
                            if (status == HomeStatus.loading) {
                              return Center(child: CircularProgressIndicator());
                            } else if (status == HomeStatus.success) {
                              final data = context.watch<HomeProvider>().data;
                              return Wrap(
                                runSpacing: 20,
                                spacing: 15,
                                children: List.generate(data.length, (index) {
                                  final item = data[index];
                                  return ProductWidget(
                                    index: index,
                                    product: item,
                                    homeReadProvider: homeReadProvider,
                                  );
                                }),
                              );
                            } else {
                              return Center(
                                child: Text('Xatolik bor qayta urunib koring'),
                              );
                            }
                          },
                        ),
                      ),
                      SizedBox(height: 50),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

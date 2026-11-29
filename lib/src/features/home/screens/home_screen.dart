import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:uzum_market_project/src/features/home/provider/home_provider.dart';
import 'package:uzum_market_project/src/features/home/widgets/app_row.dart';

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
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppRow(),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/orange.svg',
                            colorFilter: ColorFilter.mode(
                              Colors.orange,
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Muddatli to'lov",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(width: 16),
                          Text(
                            hometWatchProvider.categories.isNotEmpty
                                ? hometWatchProvider.categories[0]
                                : '',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          'assets/images/uzumimg.png',
                          fit: BoxFit.cover,
                          height: 250,
                          width: double.infinity,
                        ),
                      ),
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
                                  return Container(
                                    height: 310,
                                    width: 180,
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.grey.shade200,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              child: Image.network(
                                                data[index]['image'],
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 5,

                                              child: IconButton(
                                                onPressed: () {
                                                  homeReadProvider.fav(
                                                    item['id'],
                                                  );
                                                  setState(() {});
                                                },
                                                icon: Icon(
                                                  homeReadProvider.tanlanganlar
                                                          .contains(item['id'])
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  color:
                                                      homeReadProvider
                                                          .tanlanganlar
                                                          .contains(item['id'])
                                                      ? Colors.red
                                                      : Colors.black,
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              left: 5,
                                              child: ValueListenableBuilder(
                                                valueListenable: isDelete,
                                                builder: (context, value, child) {
                                                  return IconButton(
                                                    onPressed: value
                                                        ? null
                                                        : () {
                                                            context
                                                                .read<
                                                                  HomeProvider
                                                                >()
                                                                .deleteUzumMarket(
                                                                  data[index]['id'],
                                                                );
                                                                setState(() {});
                                                            context
                                                                .read<
                                                                  HomeProvider
                                                                >()
                                                                .getUzumMarketPr();
                                                            setState(() {});
                                                          },
                                                    icon:
                                                        value &&
                                                            data[index]['id'] ==
                                                                context
                                                                    .watch<
                                                                      HomeProvider
                                                                    >()
                                                                    .deletingID
                                                        ? CircularProgressIndicator()
                                                        : Icon(Icons.delete_outline,color: Colors.red,),
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          data[index]['desc'],
                                          style: TextStyle(fontSize: 12),
                                        ),
                                        SizedBox(height: 5),
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              data[index]['svg'],
                                            ),
                                            SizedBox(width: 7),
                                            Text(
                                              data[index]['reting'],
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 5),
                                        Container(
                                          padding: EdgeInsets.all(3),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            color: Colors.yellow,
                                          ),
                                          child: Text(
                                            data[index]['narxOyiga'],
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          data[index]['oldingiNarx'],
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        Text(data[index]['xozirgiNarx']),
                                      ],
                                    ),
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

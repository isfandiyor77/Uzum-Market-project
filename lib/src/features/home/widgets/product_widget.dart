import 'package:flip_card/flip_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:uzum_market_project/src/features/home/provider/home_provider.dart';

class ProductWidget extends StatefulWidget {
  const ProductWidget({
    super.key,
    required this.product,
    required this.homeReadProvider,
    required this.index,
  });

  final HomeProvider homeReadProvider;
  final Map product;
  final int index;

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  double narxniDoubleParse(String narxi) {
    // * 1 2000 som -> doulb X
    print(">>>>> Narxi $narxi");
    String somSiz = narxi.replaceAll("so'm", '');
    print(">>>>> Somsiz $somSiz");
    String temp = somSiz.trim().replaceAll(' ', '');
    print('Temp $temp');
    double narx = double.tryParse(temp) ?? 0;
    return narx;
  }

  @override
  Widget build(BuildContext context) {
    final data = context.watch<HomeProvider>().data;
    final item = data[widget.index];
    return FlipCard(
      back: SizedBox(
        height: 310,
        width: 180,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            ValueListenableBuilder(
              valueListenable: isDelete,
              builder: (context, value, child) => IconButton.filled(
                onPressed: value
                    ? null
                    : () {
                        context.read<HomeProvider>().deleteUzumMarket(
                          widget.product['id'],
                        );
                        setState(() {});
                        context.read<HomeProvider>().getUzumMarketPr();
                        setState(() {});
                      },
                icon:
                    value &&
                        widget.product['id'] ==
                            context.watch<HomeProvider>().deletingID
                    ? CircularProgressIndicator()
                    : Icon(Icons.delete_outline, color: Colors.red),
              ),
            ),
            IconButton.filled(
              onPressed: () {
                widget.homeReadProvider.fav(item['id']);
                setState(() {});
              },
              icon: Icon(
                widget.homeReadProvider.tanlanganlar.contains(
                      widget.product['id'],
                    )
                    ? Icons.favorite
                    : Icons.favorite_border,
                color:
                    widget.homeReadProvider.tanlanganlar.contains(
                      widget.product['id'],
                    )
                    ? Colors.red
                    : Colors.black,
              ),
            ),
          ],
        ),
      ),
      front: Container(
        height: 315,
        width: 180,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              spreadRadius: 10,
              blurRadius: 20,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    widget.product['image'],
                    fit: BoxFit.cover,
                  ),
                ),
                // Positioned(
                //   top: 0,
                //   right: 5,

                //   child: IconButton(
                //     onPressed: () {
                //       // homeReadProvider.fav(item['id']);
                //       // setState(() {});
                //     },
                //     icon: Icon(
                //       widget.homeReadProvider.tanlanganlar.contains(widget.product['id'])
                //           ? Icons.favorite
                //           : Icons.favorite_border,
                //       color:
                //           widget.homeReadProvider.tanlanganlar.contains(
                //             widget.product['id'],
                //           )
                //           ? Colors.red
                //           : Colors.black,
                //     ),
                //   ),
                // ),
                // Positioned(
                //   top: 0,
                //   left: 5,
                //   child: ValueListenableBuilder(
                //     valueListenable: isDelete,
                //     builder: (context, value, child) {
                //       return IconButton(
                //         onPressed: value
                //             ? null
                //             : () {
                //                 context.read<HomeProvider>().deleteUzumMarket(
                //                   widget.product['id'],
                //                 );
                //                 setState(() {});
                //                 context.read<HomeProvider>().getUzumMarketPr();
                //                 setState(() {});
                //               },
                //         icon:
                //             value &&
                //                 widget.product['id'] ==
                //                     context.watch<HomeProvider>().deletingID
                //             ? CircularProgressIndicator()
                //             : Icon(Icons.delete_outline, color: Colors.red),
                //       );
                //     },
                //   ),
                // ),
              ],
            ),
            Text(
              widget.product['desc'],
              style: TextStyle(fontSize: 12),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 5),
            Row(
              children: [
                SvgPicture.asset(widget.product['svg']),
                SizedBox(width: 7),
                Text(
                  widget.product['reting'],
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
            SizedBox(height: 5),
            Container(
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.yellow,
              ),
              child: Text(
                "${(narxniDoubleParse(widget.product['xozirgiNarx']) ~/ 12)} so'm",
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(height: 10),
            Text(
              widget.product['oldingiNarx'],
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Text(widget.product['xozirgiNarx']),
              SvgPicture.asset('assets/icons/Button.svg'),
            ]),
          ],
        ),
      ),
    );
  }
}

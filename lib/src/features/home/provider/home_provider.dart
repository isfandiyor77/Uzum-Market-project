import 'package:flutter/material.dart';
import 'package:uzum_market_project/src/features/home/repository/home_repository.dart';

enum HomeStatus { loading, success, error }

class HomeProvider extends ChangeNotifier {
  bool bosil = false;
  Set<String> tanlanganlar = {};

  void fav(String id) {
    if (tanlanganlar.contains(id)) {
      tanlanganlar.remove(id);
    } else {
      tanlanganlar.add(id);
    }
    bosil = tanlanganlar.contains(id);
    notifyListeners();
  }

  

  Future<void> deleteUzumMarket(String id) async {
    String deletingID = id;
    isDelete.value = true;
    try {
      await HomeRepository.deleteUzumMarketProject(id);
      isDelete.value = false;
      getUzumMarketPr();
    } catch (e) {
      isDelete.value = false;
      notifyListeners();
    }
  }

  String deletingID = "";
  HomeStatus status = HomeStatus.loading;
  List data = [];
  Future<void> getUzumMarketPr() async {
    print('Uzum market get ishga tushdi');
    try {
      final result = await HomeRepository.getUzumMarketProjects();
      status = HomeStatus.success;
      data = result;
      print('Ishladi ku jigar ');
      notifyListeners();
    } catch (e) {
      print('DId not work $e');
      status = HomeStatus.error;
      notifyListeners();
    }
  }

  List<String> categories = [
    'Elektronika      ',
        'Maishiy texnika      ',
        'Kiyim      ',
        'Poyabzallar      ',
        'Aksessuarlar      ',
        'Go‘zallik va parvarish      ',
        'Salomatlik',
  ];
  int tallangan = 0;
  bool bosildimi = false;

  void tf(int index) {
    tallangan = index;
    bosildimi = true;
    notifyListeners();
  }
}

ValueNotifier<bool> isDelete = ValueNotifier(false);

import '../models/Recept.dart';

class FavouriteService {
  static List<Recept> favourites = [];
  static bool isFavourite (Recept recept){
    return favourites.any((r)=>r.id == recept.id);
  }
  static void toggleFavourite(Recept recept){
    if (isFavourite(recept)){
      favourites.removeWhere((r)=>r.id == recept.id);
    }else{
      favourites.add(recept);
    }
  }
}
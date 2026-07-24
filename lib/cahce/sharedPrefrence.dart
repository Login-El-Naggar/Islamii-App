import 'package:shared_preferences/shared_preferences.dart';

void saveData(int suraIndex) async {
  var sharedPrefs = await SharedPreferences.getInstance();
  List<String> mostRecent = sharedPrefs.getStringList("Most_recent") ?? [];

  if (mostRecent.contains('$suraIndex')) {
    mostRecent.remove('$suraIndex');
    mostRecent.insert(0, '$suraIndex');
  } else {
    mostRecent.insert(0, '$suraIndex');
  }
  if (mostRecent.length > 5) {
    mostRecent.removeLast();
  }
  sharedPrefs.setStringList("Most_recent", mostRecent);
}

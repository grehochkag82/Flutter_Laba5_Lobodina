import 'package:lab5_async/lab5_async.dart' as lab5_async;

void main() async{
  
  try{
    String data = await fetchData();
    print(data);
  }catch(e){
    print("Ошибка: $e");
  }
  await loadProfile();
}

// Future<String> fetchMessage(){
//   return Future.delayed(
//     Duration(seconds:2),
//     ()=>'Привет из будущего',
//   );
// }

// void main(){
//   print("Начало программы");

//   print('Загружаем сообщение');
//   String message = await fetchMessage();
//   print(message);

//     print("Конец программы");
// }

Future<String> fetchUser() async{
  await Future.delayed(Duration(seconds: 1));
  return'Пользователь: Артем';
}

Future<String> fetchAvatar() async{
  await Future.delayed(Duration(seconds: 1));
  return'АватарЖ avatar.png';
}

Future<void> loadProfile() async{
  print('');

  String user = await fetchUser();
  print(user);

  String avatar = await fetchAvatar();
  print(avatar);

  print("Профиль загружен");
}
Future<String> fetchData() async{
  await Future.delayed(Duration(seconds:1));
  throw Exception(
    'Сервер недоступен'
  );
}


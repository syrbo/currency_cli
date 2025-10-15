import 'dart:io';

const Map<String,double> currances = {
  'eur':0.010822629,
  'usd':0.012578317, 
  'gbp':0.0094218219};

void main() {

  currances.forEach((key, value) {
    print('$key');
  });

  print('Введите валюту (из выше предложенных):');
  String? choise;
  while(true){
    choise = stdin.readLineSync();
    choise = choise?.toLowerCase();
    if(choise != null && currances.containsKey(choise)){
      break;
    }else{
      print('Неверная валюта, введите снова:');
    }
  }

  print('Введите сумму перевода (в RUB):');
  int? rub;

  while(true){
    try {
    rub = int.parse(stdin.readLineSync()!);        
    } on FormatException {
      print('Вы ввели не число!');
    }
    if(rub != null){
      break;
    }else{
      print('Попробуйте снова:');
    }
  } 
  
  print('$rub RUB в ' + choise.toUpperCase() + ' будет: ' + convert(rub, choise).toString());
}

String convert(a,b) {
  double answer = a * currances[b];
  return answer.toStringAsFixed(2);
}
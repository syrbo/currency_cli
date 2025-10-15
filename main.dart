import 'dart:io';

const Map<String,double> currances = {
  'eur':0.010822629,
  'usd':0.012578317, 
  'gbp':0.0094218219};

void main() {
  currances.forEach((key, value) {
    print('$key');
  });
  print('Введите валюту (из выше предложенных)');
  String? choise = stdin.readLineSync();
  if(currances.containsKey(choise)){
    print('Введите сумму перевода (в RUB)');
    int? rub = int.parse(stdin.readLineSync()!);
    print('$rub RUB в ' + choise!.toUpperCase() + ' будет:' + convert(rub, choise).toString());
  }else{
    print('повторите попытку');
  }
}

double convert(a,b) {
  return a * currances[b];
}

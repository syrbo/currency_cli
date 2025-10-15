import 'dart:io';

const Map<String, double> rubTo = {
  'eur': 0.010822629,
  'usd': 0.012578317,
  'gbp': 0.0094218219,
};
const Map<String, double> toRub = {'eur': 91.71, 'usd': 78.72, 'gbp': 105.11};

void main() {
  print('Какой режим вы хотите? (ввелите число)');
  print('1. ... в RUB; 2. RUB в ...');
  int? mode;
  while (true) {
    try {
      mode = int.parse(stdin.readLineSync()!);
    } on FormatException {
      print('Вы ввели не число!');
    }
    if (mode == 1 || mode == 2) {
      break;
    } else {
      print('Попробуйте снова:');
    }
  }

  toRub.forEach((key, value) {
    print('$key');
  });

  print('Введите валюту (из выше предложенных):');
  String? currency;
  while (true) {
    currency = stdin.readLineSync();
    currency = currency?.toLowerCase();
    if (toRub.containsKey(currency)) {
      break;
    } else {
      print('Неверная валюта, введите снова:');
    }
  }

  print('Введите сумму перевода:');
  int? money;
  while (true) {
    try {
      money = int.parse(stdin.readLineSync()!);
      break;
    } on FormatException {
      print('Вы ввели не число! Попробуйте снова:');
    }
  }

  if (mode == 1) {
    print(conc(money, currency!, 'RUB', toRub));
  } else {
    print(conc(money, 'RUB', currency!, rubTo));
  }
}

String conc(num a, String from, String to, Map<String, double> rates) {
  double result = convert(a, from, to, rates);
  return '$a $from в $to будет: ${result.toStringAsFixed(2)}';
}

double convert(num amount, String from, String to, Map<String, double> rates) {
  if (to == 'RUB') {
    return amount * rates[from]!;
  } else {
    return amount * rates[to]!;
  }
}

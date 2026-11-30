import 'package:flutter_test/flutter_test.dart';
import 'package:tradutor_top_destro/main.dart';

void main() {
  test('aceita palavras com os tres campos preenchidos', () {
    final palavra = Palavra(portugues: 'Chave', ingles: 'Key', japones: '鍵');

    expect(palavra.portugues, 'Chave');
    expect(palavra.ingles, 'Key');
    expect(palavra.japones, '鍵');
  });

  for (final campo in ['portugues', 'ingles', 'japones']) {
    test('rejeita o campo $campo vazio ou apenas com espacos', () {
      final campos = {'portugues': 'Chave', 'ingles': 'Key', 'japones': '鍵'};

      for (final valor in ['', '   ']) {
        campos[campo] = valor;
        expect(
          () => Palavra(
            portugues: campos['portugues']!,
            ingles: campos['ingles']!,
            japones: campos['japones']!,
          ),
          throwsA(
              isA<ArgumentError>().having((erro) => erro.name, 'name', campo)),
        );
      }
    });
  }
}

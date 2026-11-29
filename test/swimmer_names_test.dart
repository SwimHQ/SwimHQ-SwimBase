import 'package:flutter_test/flutter_test.dart';
import 'package:swimbase/models.dart';

Swimmer _s(String first, String last) => Swimmer(
  id: '$first $last',
  firstName: first,
  lastName: last,
  birthDate: DateTime(2010),
  gender: 'male',
);

void main() {
  test('lists show Last, First Middle', () {
    expect(_s('Brendan Matthew', 'Sison').listName, 'Sison, Brendan Matthew');
    expect(_s('Maria Luisa', 'Dela Cruz').listName, 'Dela Cruz, Maria Luisa');
    expect(listNameOf('Ana', ''), 'Ana');
  });

  test('swimmers sort A to Z by last name, then first name', () {
    final list = [
      _s('Lucas', 'Vera'),
      _s('Shoichi', 'Tao'),
      _s('Brendan Matthew', 'Sison'),
      _s('Titus Rafael', 'Sia'),
      _s('Marc', 'Chua'),
      _s('Anna', 'chua'),
    ]..sort(compareSwimmers);
    expect(list.map((s) => s.listName), [
      'chua, Anna',
      'Chua, Marc',
      'Sia, Titus Rafael',
      'Sison, Brendan Matthew',
      'Tao, Shoichi',
      'Vera, Lucas',
    ]);
  });
}

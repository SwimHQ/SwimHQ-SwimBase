import 'package:flutter_test/flutter_test.dart';
import 'package:swimbase/models.dart';

void main() {
  bool m(String s) => nameMatchesSearch(s, 'Danielle Gaelle T', 'Chan');

  test('empty search shows everyone', () {
    expect(m(''), isTrue);
    expect(m('   '), isTrue);
  });

  test('matches first, middle or last name, any capitals', () {
    expect(m('chan'), isTrue);
    expect(m('DANI'), isTrue);
    expect(m('gaelle'), isTrue);
  });

  test('every word must match, commas ignored', () {
    expect(m('chan dan'), isTrue);
    expect(m('Chan, Danielle'), isTrue);
    expect(m('chan dior'), isFalse);
    expect(m('ang'), isFalse);
  });
}

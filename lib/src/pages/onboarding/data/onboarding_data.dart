import 'package:freshline/src/utils/icons.dart';

enum Intro {
  source(
    'See what’s ready to move today',
    'Live lots from verified producers near you — graded and priced before you commit.',
    'farm-field.jpg',
    'A farmer holding a crate of vegetables beside rows of crops',
    ('Adeyemi Farms', Glyph.sprout),
    ('Grade A', Glyph.verified),
    [
      ('1,240 kg', Glyph.basket),
      ('30 km', Glyph.pin),
      ('₦610/kg', Glyph.money),
    ],
  ),
  move(
    'Move it before it wilts',
    'Book a cold van, watch the route live, and know the moment it reaches the store.',
    'cold-van.jpg',
    'Crates of fresh produce on a pickup truck',
    ('SHP-0912 · Cold van', Glyph.sprout),
    ('In transit', Glyph.truck),
    [('5.8°C', Glyph.truck), ('4h 20m', Glyph.time), ('25 km away', Glyph.pin)],
  ),
  pay(
    'Get paid when it lands',
    'Funds sit in escrow until delivery is confirmed. Nobody chases anybody.',
    'payment-terminal.jpg',
    'A phone tapping a green payment terminal',
    ('Escrow · PAY-2291', Glyph.escrow),
    ('Released', Glyph.money),
    [('Escrow', Glyph.escrow), ('₦195,200', Glyph.money), ('24h', Glyph.time)],
  );

  const Intro(
    this.title,
    this.description,
    this.asset,
    this.imageLabel,
    this.tag,
    this.status,
    this.metrics,
  );

  final String title;
  final String description;
  final String asset;
  final String imageLabel;
  final (String, Glyph) tag;
  final (String, Glyph) status;
  final List<(String, Glyph)> metrics;

  static Intro fromIndex(int index) {
    return .values.elementAt(index);
  }
}

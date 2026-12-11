import 'package:natively/natively.dart';

enum Glyph {
  sprout(Icons.spa_outlined, SFSymbols.leaf),
  truck(Icons.local_shipping_outlined, SFSymbols.truckBox),
  basket(Icons.shopping_basket_outlined, SFSymbols.basket),
  store(Icons.warehouse_outlined, SFSymbols.building2),
  check(Icons.check_circle_outline, SFSymbols.checkmarkCircle),
  verified(Icons.verified_outlined, SFSymbols.checkmarkSeal),
  escrow(Icons.verified_user_outlined, SFSymbols.checkmarkShield),
  money(Icons.payments_outlined, SFSymbols.banknote),
  account(Icons.account_circle_outlined, SFSymbols.personCropCircle),
  bell(Icons.notifications_none, SFSymbols.bell),
  pin(Icons.location_on_outlined, SFSymbols.mappinCircle),
  time(Icons.schedule, SFSymbols.clock),
  box(Icons.inventory_2_outlined, SFSymbols.shippingbox),
  northeast(Icons.arrow_outward, SFSymbols.arrowUpRight),
  forward(Icons.arrow_forward, SFSymbols.arrowRight),
  next(Icons.chevron_right, SFSymbols.chevronRight),
  more(Icons.more_vert, SFSymbols.ellipsis),
  home(Icons.home_filled, SFSymbols.houseFill),
  star(Icons.star_border, SFSymbols.star),
  calendar(Icons.calendar_today_outlined, SFSymbols.calendar),
  back(Icons.arrow_back, SFSymbols.arrowLeft);

  const Glyph(this.material, this.ios);

  final IconData material;
  final SFSymbol ios;

  Icon get tabIcon => Icon.adaptive(material: material, sfSymbol: ios);

  Icon icon({double size = 20, Color? color}) {
    return Icon.adaptive(
      material: material,
      sfSymbol: ios,
      size: size,
      color: color,
    );
  }
}

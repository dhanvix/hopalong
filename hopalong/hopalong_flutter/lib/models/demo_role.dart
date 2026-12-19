/// Phase 1 demo personas for the Hyderabad / MRCET corridor.
enum DemoRole {
  arjun(
    email: 'arjun.reddy@mrcet.edu.in',
    shortName: 'Arjun',
    menuLabel: 'Arjun (Rider)',
    roleTag: 'Rider',
    route: 'Secunderabad → MRCET',
    initials: 'AR',
    womenOnly: false,
  ),
  riya(
    email: 'riya.sharma@mrcet.edu.in',
    shortName: 'Riya',
    menuLabel: 'Riya (Driver - Car)',
    roleTag: 'Driver · Car',
    route: 'Secunderabad → MRCET via Kompally',
    initials: 'RS',
    womenOnly: false,
  ),
  kabir(
    email: 'kabir.nair@mrcet.edu.in',
    shortName: 'Kabir',
    menuLabel: 'Kabir (Driver - Bike)',
    roleTag: 'Driver · Bike',
    route: 'Kompally → MRCET',
    initials: 'KN',
    womenOnly: false,
  ),
  meera(
    email: 'meera.rao@mrcet.edu.in',
    shortName: 'Meera',
    menuLabel: 'Meera (Driver - Car, Women-Only)',
    roleTag: 'Driver · Car',
    route: 'Kompally → MRCET',
    initials: 'MR',
    womenOnly: true,
  );

  const DemoRole({
    required this.email,
    required this.shortName,
    required this.menuLabel,
    required this.roleTag,
    required this.route,
    required this.initials,
    required this.womenOnly,
  });

  final String email;
  final String shortName;
  final String menuLabel;
  final String roleTag;
  final String route;
  final String initials;
  final bool womenOnly;
}

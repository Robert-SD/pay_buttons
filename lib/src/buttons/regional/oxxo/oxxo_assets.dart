import '../../../base/pay_button_vector.dart';
import 'package:flutter/widgets.dart';
import 'package:vector_graphics/vector_graphics.dart';

import 'oxxo_color.dart';

/// Vector asset generator for Mexican OXXO payment branding.
class OxxoAssets {
  OxxoAssets._();

  /// Renders the official full OXXO badge logo with yellow top/bottom stripes.
  static Widget logo({required OxxoColor color, double height = 24.0}) {
    return VectorGraphic(
      loader: _oxxoFullBadgeVec,
      height: height,
      fit: BoxFit.contain,
    );
  }

  /// Renders the standalone OXXO 'O' mark.
  static Widget oMark({required OxxoColor color, double height = 24.0}) {
    final VecBytesLoader loader =
        color == OxxoColor.red ? _oxxoOMarkWhiteVec : _oxxoOMarkRedVec;

    return VectorGraphic(
      loader: loader,
      height: height,
      fit: BoxFit.contain,
    );
  }

  // BEGIN GENERATED VEC ASSETS
  static const VecBytesLoader _oxxoOMarkWhiteVec = VecBytesLoader(
      'Yi2IAAEpAADcQgAAoEIc/////wMAAP//GwAAAAwAAAAAAgICAgMAAgICAgM0AAAAAABcQgAA'
      'oEDNzMRBAACgQAAAAACamaVBAAAAAAAAIEIAAAAAMzNtQs3MxEEAAJZCAABcQgAAlkLNzKpC'
      'AACWQgAA3EIzM21CAADcQgAAIEIAANxCmpmlQc3MqkIAAKBAAABcQgAAoEAAAFxCAACwQWZm'
      'kkIAALBBAACwQs3M8EEAALBCAAAgQgAAsEKamUdCZmaSQgAAaEIAAFxCAABoQjMzE0IAAGhC'
      'AACwQZqZR0IAALBBAAAgQgAAsEHNzPBBMzMTQgAAsEEAAFxCAACwQTAeAAAAAP//');

  static const VecBytesLoader _oxxoOMarkRedVec = VecBytesLoader(
      'Yi2IAAEpAADcQgAAoEIcIADn/wMAAP//GwAAAAwAAAAAAgICAgMAAgICAgM0AAAAAABcQgAA'
      'oEDNzMRBAACgQAAAAACamaVBAAAAAAAAIEIAAAAAMzNtQs3MxEEAAJZCAABcQgAAlkLNzKpC'
      'AACWQgAA3EIzM21CAADcQgAAIEIAANxCmpmlQc3MqkIAAKBAAABcQgAAoEAAAFxCAACwQWZm'
      'kkIAALBBAACwQs3M8EEAALBCAAAgQgAAsEKamUdCZmaSQgAAaEIAAFxCAABoQjMzE0IAAGhC'
      'AACwQZqZR0IAALBBAAAgQgAAsEHNzPBBMzMTQgAAsEEAAFxCAACwQTAeAAAAAP//');

  static const VecBytesLoader _oxxoFullBadgeVec = VecBytesLoader(
      'Yi2IAAEpH3VdRDNz4EMc/////wMAAP//HBCx+/8DAQD//xwgAOf/AwIA//8bAAAACQAAAAAC'
      'AQIBAgECASIAAAAAAACC4kc7GONaQoLiRzvl+MhBvTW+QXlAjT/ChlRCeUCNPwwlUER5QI0/'
      'OXpXRHlAjT9GbV1E5fjIQUZtXUQY41pCRm1dRJzxxENGbV1EcL7TQzl6V0Scvd9DDCVQRJy9'
      '30PChlRCnL3fQ701vkGcvd9DguJHO3C+00OC4kc7nPHEQ4LiRzsY41pCGwABAAcAAAAAAgEC'
      'AQEBFgAAAAApeR0/cj5FQil5HT9fr7BBXwa0QZzc7zo370VCnNzvOhg/UUSc3O862P1XRJzc'
      '7zocdV1EX6+wQRx1XURyPkVCHHVdRPuCS0IpeR0/+4JLQil5HT9yPkVCGwACAAcAAAAAAQIB'
      'AgEBFgAAAAAcdV1EGy/HQxx1XUTMy8dDHHVdRKRo1UPY/VdEX3PgQxg/UURfc+BDN+9FQl9z'
      '4ENfBrRBX3PgQyl5HT+kaNVDKXkdP8zLx0MpeR0/Gy/HQxx1XUQbL8dDGwADADkAAAAAAgIC'
      'AgMAAgICAgMAAQIBAQEBAQIBAQIBAQIBAQECAQEBAQECAQECAQECAQEDAAICAgIDAAICAgLK'
      'AAAAAAAAiFAZRNnsX0OIUBlENmySQ1onJ0SoW65DEjs4RKhbrkM5TUlEqFuuQ5wlV0Q2bJJD'
      'nCVXRNnsX0OcJVdEAfsaQzlNSUQ6OMZCEjs4RDo4xkJaJydEOjjGQohQGUQB+xpDiFAZRNns'
      'X0MGO71B2exfQwY7vUE2bJJD1RGeQqhbrkPNVxNDqFuuQ2qgV0OoW65D+oCHQzZskkP6gIdD'
      '2exfQ/qAh0MB+xpDaqBXQzo4xkLNVxNDOjjGQtURnkI6OMZCBju9QQH7GkMGO71B2exfQxx1'
      'XUTxXrtDrwmKQ/Feu0PIiI9DYHq3Q7umlEMnJ7JDxDuaQ5X3qkNYSrlDS/mCQ6baxkNsRZRD'
      'sPLVQ+cCgENmwMhDCh1eQ/9b6EOrrgxDwWXyQ3605ULhM99Dl/yoQh8q1UNwpdxCrTq5Q8JN'
      'NkMl1JxDj7zaQkHHkkNSOadCjT1/Q9IW5EKrq4lDTNMLQ5/EqUNOI15D5AmHQ5vJm0PwZXVD'
      'WK2rQ6LEXEOgPrpDCeArQ/Feu0MpeR0/8V67Qyl5HT8nApVCXsoXRCcClULcLhVEQ2KkQvS4'
      'EkSr/7hCxg0QRJCE1EIOiABElzg6Q6t880OZphdDw2fkQ6QrQEMOmvFDJA5iQ1L70UNBvplD'
      'svTHQ3eopkOTJttDcda1QzIt5UM67KhD448ARNjxhEMnww5Ec2apQ5nJE0RkSrZD1l0dRAQT'
      'p0NkVxhEEi+aQ+pKCETfB2JDSKgZRDqeCENBUx9EMcXWQqn8JEQuz6BCCFsvRCcClUIcdV1E'
      'JwKVQhx1XUTxXrtDsLglRNnsX0OwuCVEgqU2Q04CLkTUMxVDEjs4RNQzFUPWc0JE1DMVQ+O7'
      'SkSCpTZD47tKRNnsX0Pju0pE9paEQ9ZzQkTNT5VDEjs4RM1PlUNOAi5EzU+VQ7C4JUT2loRD'
      'sLglRNnsX0ONnJJC2exfQ42ckkKCpTZDe+nUQtQzFUPNVxND1DMVQ5c0PEPUMxVDDltdQ4Kl'
      'NkMOW11D2exfQw5bXUP2loRDlzQ8Q81PlUPNVxNDzU+VQ3vp1ELNT5VDjZySQvaWhEONnJJC'
      '2exfQzAeAAAAAP//HgEAAQD//x4CAAEA//8eAwACAP//');
  // END GENERATED VEC ASSETS
}

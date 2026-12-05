import '../../../base/pay_button_vector.dart';
import 'package:flutter/widgets.dart';
import 'package:vector_graphics/vector_graphics.dart';

import 'upi_color.dart';

/// Vector asset generator for India UPI (Unified Payments Interface) branding.
class UpiAssets {
  UpiAssets._();

  /// Renders the official UPI logo (wordmark with dual directional arrows).
  static Widget logo({required UpiColor color, double height = 24.0}) {
    final VecBytesLoader loader = switch (color) {
      UpiColor.white => _upiLogoWhiteVec,
      UpiColor.black || UpiColor.navy => _upiLogoDarkVec,
      UpiColor.orange => _upiLogoOrangeVec,
    };

    return VectorGraphic(
      loader: loader,
      height: height,
      fit: BoxFit.contain,
    );
  }

  /// Renders the standalone UPI dual directional arrows emblem.
  static Widget emblem({required UpiColor color, double height = 24.0}) {
    final VecBytesLoader loader = switch (color) {
      UpiColor.white || UpiColor.black || UpiColor.navy => _upiEmblemDefaultVec,
      UpiColor.orange => _upiEmblemOrangeVec,
    };

    return VectorGraphic(
      loader: loader,
      height: height,
      fit: BoxFit.contain,
    );
  }

  // BEGIN GENERATED VEC ASSETS
  static const VecBytesLoader _upiLogoWhiteVec = VecBytesLoader(
      'Yi2IAAEpAAC6QwAAzkIcODEu/wMAAP//HEWMAv8DAQD//xwgefT/AwIA//8bAAAADAAAAAAC'
      'AQICAQEBAQEBAyIAAABAiu9Cj0K9Qrue7UKk8MRCX4/mQmZmykJfj95CZmbKQuLMKEFmZspC'
      'ho/6QGZmykI+rrdA4XrIQny4jkC4nsRCAkhBQK7HwEKRCjdAzUy8QlQAYEAp3LZCuEfhQS1c'
      'P0DSzD5CLVw/QIQUzkGk8KNCA4DPQqTwo0I2s/tCLVw/QOM6EUMtXD9AGwABABQAAAAAAgEB'
      'AQEBAQEBAQEBAQECAgECAzYAAAB69IdDZ7i2QKNQh0P3zHxAHkWGQ1NcP0B61IRDU1w/QCdc'
      'HkNTXD9AeRQZQxqusUG2nixDGq6xQbaeLEMarrFBJ5x6QxqusUH+/3RDSuEqQo0CJ0NK4SpC'
      'jQInQ3M9KkJQeBNDcz0qQstMA0NnZspCE64WQ2dmykLqkSFD+Sh3QnlUeUP5KHdCywx8Q/ko'
      'd0IdxX5DiOtzQsKVgENzPWxCPMqBQ1+PZEIJl4JDnJlbQnD9gkMXrlBC4FqIQ1y4TkFHwYhD'
      '4qMgQcysiEMLKfRAevSHQ2e4tkAbAAIABQAAAAABAQEDCAAAAAAAAHoUjUOkcMlCXE+DQ6Rw'
      'yUIK15BDSOEqQCicmkNI4SpAGwADAAQAAAAAAQEDBgAAAMxsq0O4HjVACte3QzsKUEKk0J1D'
      'aGbKQhsABAAEAAAAAAEBAwYAAACux6JDuB41QCgcr0M7ClBCPiqVQ2hmykIwHgAAAAD//x4B'
      'AAAA//8eAgAAAP//HgMAAQD//x4EAAIA//8=');

  static const VecBytesLoader _upiLogoDarkVec = VecBytesLoader(
      'Yi2IAAEpAAC6QwAAzkIc/////wMAAP//HEWMAv8DAQD//xwgefT/AwIA//8bAAAADAAAAAAC'
      'AQICAQEBAQEBAyIAAABAiu9Cj0K9Qrue7UKk8MRCX4/mQmZmykJfj95CZmbKQuLMKEFmZspC'
      'ho/6QGZmykI+rrdA4XrIQny4jkC4nsRCAkhBQK7HwEKRCjdAzUy8QlQAYEAp3LZCuEfhQS1c'
      'P0DSzD5CLVw/QIQUzkGk8KNCA4DPQqTwo0I2s/tCLVw/QOM6EUMtXD9AGwABABQAAAAAAgEB'
      'AQEBAQEBAQEBAQECAgECAzYAAAB69IdDZ7i2QKNQh0P3zHxAHkWGQ1NcP0B61IRDU1w/QCdc'
      'HkNTXD9AeRQZQxqusUG2nixDGq6xQbaeLEMarrFBJ5x6QxqusUH+/3RDSuEqQo0CJ0NK4SpC'
      'jQInQ3M9KkJQeBNDcz0qQstMA0NnZspCE64WQ2dmykLqkSFD+Sh3QnlUeUP5KHdCywx8Q/ko'
      'd0IdxX5DiOtzQsKVgENzPWxCPMqBQ1+PZEIJl4JDnJlbQnD9gkMXrlBC4FqIQ1y4TkFHwYhD'
      '4qMgQcysiEMLKfRAevSHQ2e4tkAbAAIABQAAAAABAQEDCAAAAAAAAHoUjUOkcMlCXE+DQ6Rw'
      'yUIK15BDSOEqQCicmkNI4SpAGwADAAQAAAAAAQEDBgAAAMxsq0O4HjVACte3QzsKUEKk0J1D'
      'aGbKQhsABAAEAAAAAAEBAwYAAACux6JDuB41QCgcr0M7ClBCPiqVQ2hmykIwHgAAAAD//x4B'
      'AAAA//8eAgAAAP//HgMAAQD//x4EAAIA//8=');

  static const VecBytesLoader _upiLogoOrangeVec = VecBytesLoader(
      'Yi2IAAEpAAC6QwAAzkIc/////wMAAP//HEUlC/8DAQD//xsAAAAMAAAAAAIBAgIBAQEBAQED'
      'IgAAAAAAQIrvQo9CvUK7nu1CpPDEQl+P5kJmZspCX4/eQmZmykLizChBZmbKQoaP+kBmZspC'
      'Pq63QOF6yEJ8uI5AuJ7EQgJIQUCux8BCkQo3QM1MvEJUAGBAKdy2QrhH4UEtXD9A0sw+Qi1c'
      'P0CEFM5BpPCjQgOAz0Kk8KNCNrP7Qi1cP0DjOhFDLVw/QBsAAQAUAAAAAAIBAQEBAQEBAQEB'
      'AQEBAgIBAgM2AAAAevSHQ2e4tkCjUIdD98x8QB5FhkNTXD9AetSEQ1NcP0AnXB5DU1w/QHkU'
      'GUMarrFBtp4sQxqusUG2nixDGq6xQSecekMarrFB/v90Q0rhKkKNAidDSuEqQo0CJ0NzPSpC'
      'UHgTQ3M9KkLLTANDZ2bKQhOuFkNnZspC6pEhQ/kod0J5VHlD+Sh3QssMfEP5KHdCHcV+Q4jr'
      'c0LClYBDcz1sQjzKgUNfj2RCCZeCQ5yZW0Jw/YJDF65QQuBaiENcuE5BR8GIQ+KjIEHMrIhD'
      'Cyn0QHr0h0NnuLZAGwACAAUAAAAAAQEBAwgAAAAAAAB6FI1DpHDJQlxPg0OkcMlCCteQQ0jh'
      'KkAonJpDSOEqQBsAAwAEAAAAAAEBAwYAAADMbKtDuB41QArXt0M7ClBCpNCdQ2hmykIbAAQA'
      'BAAAAAABAQMGAAAArseiQ7geNUAoHK9DOwpQQj4qlUNoZspCMB4AAAAA//8eAQAAAP//HgIA'
      'AAD//x4DAAEA//8eBAAAAP//');

  static const VecBytesLoader _upiEmblemDefaultVec = VecBytesLoader(
      'Yi2IAAEpAACUQgAA0EIcRYwC/wMAAP//HCB59P8DAQD//xsAAAAEAAAAAAEBAwYAAAAAAGFm'
      'O0K4HjVAKFyPQjsKUEI9Cp1BaGbKQhsAAQAEAAAAAAEBAwYAAADheuxBuB41QEDhWEI7ClBC'
      'DB8VQGhmykIwHgAAAAD//x4BAAEA//8=');

  static const VecBytesLoader _upiEmblemOrangeVec = VecBytesLoader(
      'Yi2IAAEpAACUQgAA0EIcRSUL/wMAAP//HP////8DAQD//xsAAAAEAAAAAAEBAwYAAAAAAGFm'
      'O0K4HjVAKFyPQjsKUEI9Cp1BaGbKQhsAAQAEAAAAAAEBAwYAAADheuxBuB41QEDhWEI7ClBC'
      'DB8VQGhmykIwHgAAAAD//x4BAAEA//8=');
  // END GENERATED VEC ASSETS
}

import '../../base/pay_button_vector.dart';
import 'package:flutter/widgets.dart';
import 'package:vector_graphics/vector_graphics.dart';

import 'klarna_color.dart';

/// Vector asset generator for official Klarna branding.
class KlarnaAssets {
  KlarnaAssets._();

  /// Renders the official Klarna wordmark ("Klarna.") vector.
  static Widget wordmark({required KlarnaColor color, double height = 20.0}) {
    final VecBytesLoader loader = switch (color) {
      KlarnaColor.pink ||
      KlarnaColor.white ||
      KlarnaColor.offWhite =>
        _klarnaWordmarkDarkVec,
      KlarnaColor.black => _klarnaWordmarkLightVec,
    };

    return VectorGraphic(
      loader: loader,
      height: height,
      fit: BoxFit.contain,
    );
  }

  /// Renders the official Klarna K monogram with dot vector.
  static Widget monogram({required KlarnaColor color, double height = 22.0}) {
    final VecBytesLoader loader = switch (color) {
      KlarnaColor.pink ||
      KlarnaColor.white ||
      KlarnaColor.offWhite =>
        _klarnaMonogramDarkVec,
      KlarnaColor.black => _klarnaMonogramPinkVec,
    };

    return VectorGraphic(
      loader: loader,
      height: height,
      fit: BoxFit.contain,
    );
  }

  // BEGIN GENERATED VEC ASSETS
  static const VecBytesLoader _klarnaWordmarkDarkVec = VecBytesLoader(
      'Yi2IAAEpAACoQgAAwEEcHQUL/wMAAP//GwAAAFsAAAAAAgICAgMAAgECAQEBAQECAQICAgMA'
      'AgECAQEBAQECAgEBAQIDAAECAQEBAQECAgECAwACAgICAwACAQIBAQEBAQIBAgICAwABAQEB'
      'AwABAgEBAQEBAQEBAQIDIgEAAACPJJVCoImRQXFskUKgiZFBZoaOQjY8hUFmho5CX5hsQWaG'
      'jkLpt05BcWyRQn4dNkGPJJVCfh02QZ/cmEJ+HTZBt8KbQum3TkG3wptCX5hsQbfCm0I2PIVB'
      'n9yYQqCJkUGPJJVCoImRQUtIk0KxUK5BiHSWQrFQrkG4gJpCf3upQfq+nELwlpZByfacQpQH'
      'l0Hh+ptChlqhQeH6m0JvgadB4fqbQg8LqUHh+ptCjnWrQf32o0KOdatB/fajQjlFAkHh+ptC'
      'OUUCQeH6m0KgGgdB4fqbQuAtCkHh+ptCSnsWQcn2nEKWIStB+r6cQnUCLEG4gJpCwTkGQYh0'
      'lkLnHflAS0iTQucd+UBJrotC5x35QCBShkJU4yxBIFKGQl+YbEEgUoZCgSaWQUmui0KxUK5B'
      'S0iTQrFQrkHu2nBC5x35QJyiaULnHflAYfJjQvypBkE3Wl9CdQIsQUvqXkKWIStBTuJgQkp7'
      'FkFO4mBC4C0KQU7iYEKgGgdBTuJgQjlFAkGt6VBCOUUCQa3pUEKOdatBVFJhQo51q0FUUmFC'
      'GeJmQVRSYUJHcklBh5ZlQl3+NkHHemxCXf42QQdfc0Jd/jZBLcN2QkLPRkEtw3ZCdnFmQS3D'
      'dkKOdatB6pWDQo51q0HqlYNCyJhPQeqVg0LQRB9BEsN9Qucd+UDu2nBC5x35QNosOUJ1AixB'
      'ubw4QpYhK0HXtDpCSnsWQde0OkLgLQpB17Q6QqAaB0HXtDpCOUUCQVC8KkI5RQJBULwqQo51'
      'q0HdJDtCjnWrQdJAO0J+jHBB0kA7QnGsUkENMT9CwahAQUalRULBqEBBYGVHQsGoQEFo0UhC'
      'oIlBQXR1SkLHS0NBdHVKQjlFAkEiPUNCcT34QOnIPEKgGgdB2iw5QnUCLEHg/gRCoImRQRUd'
      '+0GgiZFBgYTvQTY8hUGBhO9BX5hsQYGE70Hpt05BFR37QX4dNkHg/gRCfh02QRtvDEJ+HTZB'
      'SjsSQum3TkFKOxJCX5hsQUo7EkI2PIVBG28MQqCJkUHg/gRCoImRQahGAUKxUK5B7Z4HQrFQ'
      'rkEytw9Cf3upQWgzFELwlpZBVKMUQpQHl0FRqxJChlqhQVGrEkJvgadBUasSQg8LqUFRqxJC'
      'jnWrQfGjIkKOdatB8aMiQjlFAkFRqxJCOUUCQVGrEkKgGgdBUasSQuAtCkFRqxJCSnsWQVSj'
      'FEKWIStBaDMUQnUCLEEytw9CwTkGQe2eB0LnHflAqEYBQucd+UALJORB5x35QGizzkFU4yxB'
      'aLPOQV+YbEFos85BgSaWQQsk5EGxUK5BqEYBQrFQrkGn+aBBjnWrQfXKwUGOdatB9crBQXh6'
      'DUCn+aBBeHoNQKf5oEGOdatBp+iIQXh6DUDT3k5BeHoNQNPeTkFGlLRAdy0tQWN/C0H99vNA'
      'EqUuQXS1y0CitDxBdLXLQHh6DUBcIAFAeHoNQFwgAUCOdatBdLXLQI51q0F0tctAYHY+QTXv'
      'WEGOdatBROmWQY51q0FPHj9BhA1FQdJvcUFTliBBxSCJQU7Rz0Cn6IhBeHoNQDAeAAAAAP//');

  static const VecBytesLoader _klarnaWordmarkLightVec = VecBytesLoader(
      'Yi2IAAEpAACoQgAAwEEc/////wMAAP//GwAAAFsAAAAAAgICAgMAAgECAQEBAQECAQICAgMA'
      'AgECAQEBAQECAgEBAQIDAAECAQEBAQECAgECAwACAgICAwACAQIBAQEBAQIBAgICAwABAQEB'
      'AwABAgEBAQEBAQEBAQIDIgEAAACPJJVCoImRQXFskUKgiZFBZoaOQjY8hUFmho5CX5hsQWaG'
      'jkLpt05BcWyRQn4dNkGPJJVCfh02QZ/cmEJ+HTZBt8KbQum3TkG3wptCX5hsQbfCm0I2PIVB'
      'n9yYQqCJkUGPJJVCoImRQUtIk0KxUK5BiHSWQrFQrkG4gJpCf3upQfq+nELwlpZByfacQpQH'
      'l0Hh+ptChlqhQeH6m0JvgadB4fqbQg8LqUHh+ptCjnWrQf32o0KOdatB/fajQjlFAkHh+ptC'
      'OUUCQeH6m0KgGgdB4fqbQuAtCkHh+ptCSnsWQcn2nEKWIStB+r6cQnUCLEG4gJpCwTkGQYh0'
      'lkLnHflAS0iTQucd+UBJrotC5x35QCBShkJU4yxBIFKGQl+YbEEgUoZCgSaWQUmui0KxUK5B'
      'S0iTQrFQrkHu2nBC5x35QJyiaULnHflAYfJjQvypBkE3Wl9CdQIsQUvqXkKWIStBTuJgQkp7'
      'FkFO4mBC4C0KQU7iYEKgGgdBTuJgQjlFAkGt6VBCOUUCQa3pUEKOdatBVFJhQo51q0FUUmFC'
      'GeJmQVRSYUJHcklBh5ZlQl3+NkHHemxCXf42QQdfc0Jd/jZBLcN2QkLPRkEtw3ZCdnFmQS3D'
      'dkKOdatB6pWDQo51q0HqlYNCyJhPQeqVg0LQRB9BEsN9Qucd+UDu2nBC5x35QNosOUJ1AixB'
      'ubw4QpYhK0HXtDpCSnsWQde0OkLgLQpB17Q6QqAaB0HXtDpCOUUCQVC8KkI5RQJBULwqQo51'
      'q0HdJDtCjnWrQdJAO0J+jHBB0kA7QnGsUkENMT9CwahAQUalRULBqEBBYGVHQsGoQEFo0UhC'
      'oIlBQXR1SkLHS0NBdHVKQjlFAkEiPUNCcT34QOnIPEKgGgdB2iw5QnUCLEHg/gRCoImRQRUd'
      '+0GgiZFBgYTvQTY8hUGBhO9BX5hsQYGE70Hpt05BFR37QX4dNkHg/gRCfh02QRtvDEJ+HTZB'
      'SjsSQum3TkFKOxJCX5hsQUo7EkI2PIVBG28MQqCJkUHg/gRCoImRQahGAUKxUK5B7Z4HQrFQ'
      'rkEytw9Cf3upQWgzFELwlpZBVKMUQpQHl0FRqxJChlqhQVGrEkJvgadBUasSQg8LqUFRqxJC'
      'jnWrQfGjIkKOdatB8aMiQjlFAkFRqxJCOUUCQVGrEkKgGgdBUasSQuAtCkFRqxJCSnsWQVSj'
      'FEKWIStBaDMUQnUCLEEytw9CwTkGQe2eB0LnHflAqEYBQucd+UALJORB5x35QGizzkFU4yxB'
      'aLPOQV+YbEFos85BgSaWQQsk5EGxUK5BqEYBQrFQrkGn+aBBjnWrQfXKwUGOdatB9crBQXh6'
      'DUCn+aBBeHoNQKf5oEGOdatBp+iIQXh6DUDT3k5BeHoNQNPeTkFGlLRAdy0tQWN/C0H99vNA'
      'EqUuQXS1y0CitDxBdLXLQHh6DUBcIAFAeHoNQFwgAUCOdatBdLXLQI51q0F0tctAYHY+QTXv'
      'WEGOdatBROmWQY51q0FPHj9BhA1FQdJvcUFTliBBxSCJQU7Rz0Cn6IhBeHoNQDAeAAAAAP//');

  static const VecBytesLoader _klarnaMonogramDarkVec = VecBytesLoader(
      'Yi2IAAEpAADAQQAAwEEcHQUL/wMAAP//GwAAABcAAAAAAQEBAQMAAgEBAQEBAgEBAwACAgIC'
      'A0AAAAAAqvGSQAAAAECq8ZJAAACwQQAAAAAAALBBAAAAAAAAAECq8ZJAAAAAQH9qgEEAAABA'
      'f2qAQT81xkAGgWdBFK4hQScxOkGHFlFBd741QbKdVUGynY1BAACwQUSLQEEAALBBEoOkQJqZ'
      'SUGkcN1Aukk0QbByHEFKDBJBrkc3QeF6vEB56ThBGQQWQPT9OEEAAABAf2qAQQAAAEAAAKxB'
      'AACIQbMLt0EAAIhBAADAQU30kEEAAMBBAACcQQAAwEGzC6dBswu3QQAAsEEAAKxBAACwQU70'
      'oEEAALBBAACYQbMLp0EAAJhBAACcQQAAmEFN9JBBTvSgQQAAiEEAAKxBAACIQTAeAAAAAP//');

  static const VecBytesLoader _klarnaMonogramPinkVec = VecBytesLoader(
      'Yi2IAAEpAADAQQAAwEEczaj//wMAAP//GwAAABcAAAAAAQEBAQMAAgEBAQEBAgEBAwACAgIC'
      'A0AAAAAAqvGSQAAAAECq8ZJAAACwQQAAAAAAALBBAAAAAAAAAECq8ZJAAAAAQH9qgEEAAABA'
      'f2qAQT81xkAGgWdBFK4hQScxOkGHFlFBd741QbKdVUGynY1BAACwQUSLQEEAALBBEoOkQJqZ'
      'SUGkcN1Aukk0QbByHEFKDBJBrkc3QeF6vEB56ThBGQQWQPT9OEEAAABAf2qAQQAAAEAAAKxB'
      'AACIQbMLt0EAAIhBAADAQU30kEEAAMBBAACcQQAAwEGzC6dBswu3QQAAsEEAAKxBAACwQU70'
      'oEEAALBBAACYQbMLp0EAAJhBAACcQQAAmEFN9JBBTvSgQQAAiEEAAKxBAACIQTAeAAAAAP//');
  // END GENERATED VEC ASSETS
}

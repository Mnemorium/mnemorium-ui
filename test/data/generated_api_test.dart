/// Tests that the generated API models compile and round-trip a HAL payload.
library;

import "package:flutter_test/flutter_test.dart";
import "package:ui/data/generated_api/model/health_response.dart";
import "package:ui/data/generated_api/model/link.dart";
import "package:ui/data/generated_api/model/self_links.dart";

void main() {
  group("Generated API models", () {
    test("HealthResponse round-trips its HAL links and status", () {
      // Arrange
      final HealthResponse response = HealthResponse(
        links: SelfLinks(
          self: Link(href: "https://mnemorium.test/api/v1/health"),
        ),
        status: "ok",
      );

      // Act
      final Map<String, dynamic> serialized = response.toJson();
      final HealthResponse parsed = HealthResponse.fromJson(serialized);

      // Assert
      expect(parsed, response);
      expect(serialized, <String, dynamic>{
        "_links": <String, dynamic>{
          "self": <String, dynamic>{
            "href": "https://mnemorium.test/api/v1/health",
          },
        },
        "status": "ok",
      });
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:smriti/data/models/objectbox_chunk.dart';

void main() {
  group('ObjectBoxChunk', () {
    test('embeddingFloats round-trips through float32 byteVector', () {
      final chunk = ObjectBoxChunk(
        documentId: 'doc-1',
        content: 'hello world',
        pageNumber: 1,
        position: 0,
        createdAt: '2026-01-01T00:00:00',
      );

      chunk.embeddingFloats = [0.25, -0.5, 1.0, 0.0];
      expect(chunk.embedding, isNotNull);
      expect(chunk.embedding!.length, 16); // 4 * 4 bytes

      final decoded = chunk.embeddingFloats;
      expect(decoded, isNotNull);
      expect(decoded!.length, 4);
      expect(decoded[0], closeTo(0.25, 1e-6));
      expect(decoded[1], closeTo(-0.5, 1e-6));
      expect(decoded[2], closeTo(1.0, 1e-6));
      expect(decoded[3], closeTo(0.0, 1e-6));
    });

    test('setting embeddingFloats to null clears embedding bytes', () {
      final chunk = ObjectBoxChunk(
        documentId: 'doc-1',
        content: 'hello',
        pageNumber: 1,
        position: 0,
        createdAt: '2026-01-01T00:00:00',
      );
      chunk.embeddingFloats = [1.0, 2.0];
      expect(chunk.embedding, isNotNull);

      chunk.embeddingFloats = null;
      expect(chunk.embedding, isNull);
      expect(chunk.embeddingFloats, isNull);
    });
  });
}

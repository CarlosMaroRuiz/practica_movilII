## Stream
Un Stream<T> es como una tubería de datos que va emitiendo valores de tipo T a lo largo del tiempo. No da todo de golpe como un Future, sino eventos secuenciales.

## async*
En Dart, async* es la combinación de:

- async → Permite usar await dentro de la función.

- * (generator) → Permite usar yield para emitir valores múltiples.
Entonces:

- Future con async = devuelve un único valor (o error).

- Stream con async* = devuelve muchos valores a lo largo del tiempo
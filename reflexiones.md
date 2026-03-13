# Reflexiones

En este ejercicio se implementaron dos representaciones de una red de Petri en Elixir.

La primera representación utiliza una lista de pares ordenados para modelar el flujo de la red. Esta forma es simple y representa directamente el grafo, pero al ejecutar una transición es necesario recorrer toda la lista para encontrar el preset y el postset.

La segunda representación utiliza estructuras explícitas de preset y postset para cada transición. Esto permite acceder directamente a los lugares de entrada y salida de una transición, haciendo que la ejecución de la transición sea más sencilla y eficiente.

Después de implementar ambas versiones, se puede observar que la representación con preset y postset simplifica la lógica de la función fire y mejora la claridad del código.

Por esta razón, para sistemas más grandes o con muchas ejecuciones de transiciones, esta segunda representación resulta más conveniente.
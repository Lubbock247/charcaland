-- Wiki de Mods (15-12-2026): razas de «Rolflin's Rites & Paths» 1.0.0-beta, del modpack Charcaland Navidad.
-- Textos y números sacados de los datos del propio mod. Las imágenes están en ../img/mods/razas/.
-- Aplicar una sola vez desde api/: npx wrangler d1 execute charcaland --remote --file=mods-razas.sql

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','rolflins-rites-and-paths','Rolflin''s Rites & Paths',
':::caja Rolflin''s Rites & Paths
Tipo: Mod de razas y clases
Autor: Rolflin
Arte: Laira
Versión: Minecraft 1.20.1 (Forge)
Modpack: Charcaland Navidad
:::
Cada jugador elige una raza y una clase. La raza cambia tu cuerpo y lo que puedes hacer en el mundo, y mejora completando ritos.

- [[Razas]]: las 12 razas, sus 39 subrazas y sus ritos.', NULL, 30, 'crown');

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','razas','Razas',
'Al empezar eliges una **raza** y una **subraza**. Las dos son **permanentes**: no se cambian ni al reiniciar la clase.

# Las razas

| Raza | Corazones | Subrazas |
|---|---|---|
| [[Humano]] | 10 | Polivalente, Especialista, Autodidacta |
| [[Elfo]] | 10 | Oscuro, Arcano, Silvano |
| [[Enano]] | 10 | De las Profundidades, Herrero, Demoledor |
| [[Orco]] | 11 | Pétreo, Devorador, Caudillo |
| [[Goblin]] | 7,5 | Jinete de Lobo, Ladrón, Chatarrero |
| [[Tritón]] | 10 | Pescador, Moldeador, Abisal |
| [[Infernal]] | 10 | Nativo, Fundidor, Pirómano |
| [[No-muerto]] | 10 | Vampiro, Esqueleto, Espectro |
| [[Slime]] | 8,5 | Enjambre, Resorte, Mitótico, Viscoso |
| [[Dracónido]] | 10 | De Fuego, De Hielo, Eléctrico, Venenoso, Ácido, De Agua |
| [[Centauro]] | 10 | Pegaso, Unicornio, Guerrero |
| [[Coloso]] | 20 | Porteador, Titán |

# Rangos y ritos

Empiezas en **Rango 0** y puedes llegar al **Rango 3**. Cada rango se gana completando un rito de tu subraza, en orden: primero el 1, luego el 2 y luego el 3. Con cada rango mejoran los rasgos de tu raza y de tu subraza.

Los ritos se hacen con el **Altar de Raza**:

- **Clic derecho** en el altar: ver tu rito y entregar las ofrendas.
- **Agachado + clic derecho**: invocar al jefe de rito, cuando el rito lo pide. Solo cuenta para ti.

| Altar de Raza | | |
|---|---|---|
| Vela | Libro | Vela |
| Lingote de oro | Diamante | Lingote de oro |
| Ladrillos de piedra | Ladrillos de piedra | Ladrillos de piedra |

# Palabras que salen en las páginas

- **HP:** puntos de vida. 2 HP son un corazón.
- **Tecla racial 1:** activa la habilidad de tu raza. Se mira y se cambia en Controles, en el apartado «Rolflin''s Rites & Paths» («Habilidad racial 1»).
- **Muro:** la penalización que tiene tu clase con un tipo de combate que no es el suyo, como la magia o las armas pesadas. Crece con tus puntos de clase y llega al máximo con 30.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='rolflins-rites-and-paths'), 1, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','humano','Humano',
':::caja Humano
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/human.png
Vida: 10 corazones
Tamaño: normal
Subrazas: Polivalente, Especialista, Autodidacta
:::
Versátil: alivia las desventajas de su clase. Tras elegir clase escoge un muro, cuya penalización se reduce según el Rango; los rasgos base negativos de la clase se reducen igual. Sin ventajas de entorno.

# Rasgos

- **Adaptable**: Reduce el muro elegido y los rasgos base negativos de tu clase.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Adaptable: reducción del muro y de los rasgos base | 10 % | 20 % | 35 % | 50 % |

# Subrazas

## Polivalente

![Polivalente](https://lubbock247.github.io/charcaland/img/mods/razas/human-polyvalent.png)

Elige un segundo muro, que recibe la mitad de la reducción.

- **Segundo muro**: Un segundo muro recibe parte de la reducción.

**Ritos**

1. **Los Tres Estilos:** Derrota 10 enemigos con cada uno de 3 estilos de combate distintos (magia, arco, armas pesadas, ligeras o desarmado).
2. **Ofrenda de los Gremios:** Ofrece en el altar un objeto de cada categoría: arma pesada, arma ligera, arco o ballesta, escudo, pieza de armadura y un pergamino o libro de hechizos.
3. **Prueba de los Dos Muros:** Invoca un jefe de rito en el altar y derrótalo usando las disciplinas de tus dos muros elegidos, con al menos el 25 % del daño en cada una (Armadura: llevar 3+ piezas; Escudos: bloquear 10 golpes).

## Especialista

![Especialista](https://lubbock247.github.io/charcaland/img/mods/razas/human-specialist.png)

La reducción de tu muro elegido es un 50 % mayor (hasta −75 % en Rango 3).

- **Maestría de Muro**: Multiplica la reducción del muro principal.

**Ritos**

1. **Dominar lo Ajeno:** Derrota 40 enemigos con la disciplina de tu muro elegido.
2. **Obra Maestra:** Ofrece en el altar un objeto de calidad alta (diamante o mejor, o encantado si no tiene nivel) de la disciplina de tu muro.
3. **Duelo de Maestría:** Invoca un jefe de rito y derrótalo causando al menos el 90 % del daño con la disciplina de tu muro.

## Autodidacta

![Autodidacta](https://lubbock247.github.io/charcaland/img/mods/razas/human-autodidact.png)

Pierdes menos puntos al reiniciar la clase o la subclase: la pérdida se reduce en el porcentaje de tu Rango.

- **Reinicio Flexible**: La pérdida de puntos al reiniciar se reduce en el porcentaje de Adaptable.
- **Erudito**: Desde Rango 2, los enemigos que derrotas dan un 15 % más de experiencia.

**Ritos**

1. **Curiosidad:** Derrota 6 enemigos de cada uno de 5 tipos de mob distintos.
2. **Biblioteca:** Rodea el altar con 15 estanterías (como una mesa de encantamientos: a 2 bloques, en su altura o una más) y ofrece 10 libros.
3. **Los Tres Saberes:** Ofrece un libro encantado con un encantamiento a su nivel máximo, una poción de nivel II y un mapa explorado casi por completo (90 %).', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 1, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','elfo','Elfo',
':::caja Elfo
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/elf.png
Vida: 10 corazones
Tamaño: normal
Subrazas: Oscuro, Arcano, Silvano
:::
Atraviesa las hojas y trepa por ellas como si fueran andamios (saltar sube, agacharse baja). No puede comer carne ni pescado.

# Rasgos

- **Paso entre Hojas**: Atraviesas las hojas y trepas por ellas.
- **Dieta élfica**: No puedes comer carne ni pescado.

# Subrazas

## Oscuro

![Oscuro](https://lubbock247.github.io/charcaland/img/mods/razas/elf-dark.png)

Ves en cualquier oscuridad. Nube de Humo (tecla racial 1, Rango 1): tú y tus aliados dentro sois invisibles y los mobs de fuera os pierden de vista. No se revela por cercanía.

- **Visión en la oscuridad**: Visión nocturna con poca luz.
- **Nube de Humo** (Rango 1): Nube que vuelve invisible todo lo que hay dentro. *(Enfriamiento: 22 s)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Nube de Humo: radio (bloques) | — | 8 | 10 | 16 |
| Nube de Humo: duración | — | 6 s | 8 s | 8 s |
| Nube de Humo: lentitud a enemigos (nivel) | — | — | — | 1 |

**Ritos**

1. **Caza Nocturna:** Derrota 30 enemigos con luz 7 o menos.
2. **Ofrenda de Humo:** Ofrece 8 fogatas y 16 carbón vegetal.
3. **Velo de Sombra:** Derrota de noche a un jefe de rito usando la Nube de Humo al menos 3 veces en el combate.

## Arcano

![Arcano](https://lubbock247.github.io/charcaland/img/mods/razas/elf-arcane.png)

La mesa de encantamientos cuenta como si su nivel fuera mayor y encantar (mesa o yunque) te cuesta menos experiencia. En Rango 3, fusiona en el yunque dos encantamientos iguales de nivel máximo para superar ese máximo en 1.

- **Saber Arcano**: Mesa de encantamientos mejorada y Fusión Arcana. *(Coste de la fusión (niveles): 30)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Saber Arcano: nivel extra de la mesa | 10 % | 20 % | 30 % | 30 % |
| Saber Arcano: experiencia de encantar | −10 % | −20 % | −30 % | −30 % |
| Saber Arcano: fusión Arcana | — | — | — | Sí |

**Ritos**

1. **Filo Encantado:** Derrota 30 enemigos con un arma que tú encantaste en la mesa.
2. **Tres Encantamientos:** Encanta 3 objetos en la mesa y ofrécelos.
3. **Dos Libros Gemelos:** Ofrece 2 libros con el mismo encantamiento a su nivel máximo.

## Silvano

![Silvano](https://lubbock247.github.io/charcaland/img/mods/razas/elf-sylvan.png)

Tus cultivos dan más cosecha; con los rangos la comida vegetal sacia más y puedes hacer crecer cultivos con la mano vacía.

- **Cosecha Abundante**: Cosecha extra de cultivos maduros.
- **Dieta vegetal** (Rango 1): La comida que no es carne ni pescado sacia más. *(Extra: 25 %)*
- **Toque Verde** (Rango 2): Clic derecho con la mano vacía: polvo de hueso gratis en un cultivo.
- **Savia**: Desde Rango 2, en biomas de bosque tienes Regeneración I. *(Nivel del efecto: I)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Cosecha Abundante: extra | 25 % | 25 % | 25 % | 50 % |
| Toque Verde: enfriamiento | — | — | 5 s | 2 s |

**Ritos**

1. **Guardabosques:** Derrota 30 enemigos en biomas de bosque.
2. **Cosecha Ritual:** Ofrece 16 de cada uno de 4 cultivos distintos (64 en total).
3. **Corazón del Bosque:** Derrota a un jefe de rito invocado con el altar en un bioma de bosque.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 2, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','enano','Enano',
':::caja Enano
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/dwarf.png
Vida: 10 corazones
Tamaño: −25 %
Subrazas: De las Profundidades, Herrero, Demoledor
:::
Pequeño y lento, pero minero nato: rompe piedra y minerales más rápido y tiene Fortuna racial en minerales (no se suma al encantamiento: cuenta el mayor).

# Rasgos

- **Tamaño:** −25 %
- **Velocidad:** −10 %
- **Minero**: Velocidad extra al romper piedra y minerales. *(Velocidad de minado extra: 25 %)*
- **Fortuna racial**: Nivel de Fortuna en minerales (nunca con Toque de Seda).

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Fortuna racial: nivel | 1 | 1 | 2 | 3 |

# Subrazas

## Enano de las Profundidades

![Enano de las Profundidades](https://lubbock247.github.io/charcaland/img/mods/razas/dwarf-deep.png)

Ves en la oscuridad bajo tierra y eres inmune a Oscuridad. Sentido de la Piedra (tecla racial 1, Rango 1) resalta minerales y lava cercanos.

- **Ojos de Cueva**: Visión nocturna sin luz de cielo; inmune a Oscuridad.
- **Sentido de la Piedra** (Rango 1): Resalta minerales y lava cercanos.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Sentido de la Piedra: radio (bloques) | — | 8 | 12 | 16 |
| Sentido de la Piedra: duración | — | 5 s | 8 s | 8 s |
| Sentido de la Piedra: enfriamiento | — | 30 s | 30 s | 20 s |

**Ritos**

1. **Bajo la Roca:** Derrota 30 enemigos bajo tierra (sin cielo encima).
2. **Tributo de las Vetas:** Ofrece 64 minerales de al menos 3 tipos.
3. **Rito del Abismo:** Derrota a un jefe de rito invocado con el altar bajo tierra.

## Herrero

![Herrero](https://lubbock247.github.io/charcaland/img/mods/razas/dwarf-smith.png)

Lo que fabricas o reparas dura más (+20 %, +40 % en Rango 2). Desde Rango 1 el yunque te cuesta la mitad de niveles. En Rango 3 lo que fabricas sale con Irrompibilidad +1 (máximo III).

- **Forja Enana**: Lo que fabricas o reparas dura más; en Rango 3 lo que fabricas sale con Irrompibilidad extra.
- **Mano de Yunque** (Rango 1): El yunque te cuesta menos niveles. *(Descuento: 50 %)*
- **Armadura Forjada**: Desde Rango 2, cada pieza de armadura fabricada por ti que llevas da +0,5 de dureza.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Forja Enana: durabilidad extra | 20 % | 20 % | 40 % | 40 % |
| Forja Enana: irrompibilidad extra | — | — | — | 1 |

**Ritos**

1. **Filo Propio:** Derrota 30 enemigos con un arma fabricada por ti.
2. **Obra del Maestro:** Ofrece un conjunto de armadura de hierro y un arma de hierro fabricados por ti.
3. **Prueba de la Forja:** Derrota a un jefe de rito llevando las 4 piezas de armadura de diamante (o netherita) fabricadas por ti.

## Demoledor

![Demoledor](https://lubbock247.github.io/charcaland/img/mods/razas/dwarf-demolisher.png)

Tu propia TNT no te hace daño y explota con un 25 % más de radio. Desde Rango 1, al romper un mineral rompes también los conectados (agachado no). En Rango 3, agachado, picas piedra en túnel de 3×3 (gasta más hambre).

- **A prueba de explosiones**: Las explosiones que provocas tú no te hacen daño. *(Radio de tu TNT: +25 %)*
- **Vetas** (Rango 1): Al romper un mineral rompes los del mismo tipo conectados.
- **Túnel** (Rango 3): Agachado, picas piedra en un túnel de 3×3 con más gasto de hambre. *(Lado del área de rotura (bloques): 3 · Hambre por bloque extra: 0,1)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Vetas: bloques conectados | — | 8 | 16 | 16 |

**Ritos**

1. **Voladura:** Derrota 20 enemigos con explosiones tuyas.
2. **Polvorín:** Fabrica y ofrece 16 TNT (fabricadas mientras haces este rito).
3. **Cataclismo:** Derrota a un jefe de rito que reciba al menos 4 explosiones tuyas.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 3, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','orco','Orco',
':::caja Orco
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/orc.png
Vida: 11 corazones
Tamaño: +10 %
Subrazas: Pétreo, Devorador, Caudillo
:::
Más grande y resistente. Una vez por vida sobrevive a un golpe letal con medio corazón. A cambio consume más hambre y es más fácil de golpear.

# Rasgos

- **Tamaño:** +10 %
- **Vida:** +10 %
- **Última Resistencia**: Sobrevives a un golpe letal con 1 HP, 1 vez por vida. Va después de las habilidades de clase y antes del Tótem. *(Invulnerable después: 1 s)*
- **Más hambre**: Consumes más hambre. *(Hambre extra: 25 %)*

# Subrazas

## Pétreo

![Pétreo](https://lubbock247.github.io/charcaland/img/mods/razas/orc-stoneskin.png)

Piel Gruesa: cada golpe que recibes hace menos daño en un valor fijo, sin mínimo.

- **Piel Gruesa**: Daño restado a cada golpe recibido.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Piel Gruesa: daño restado por golpe (HP) | 1 | 1,25 | 1,5 | 2 |

**Ritos**

1. **Piel de Roca:** Recibe 100 golpes y derrota 30 enemigos.
2. **Forja del Aguante:** Ofrece 4 obsidianas, 16 lingotes de hierro y 1 yunque.
3. **Prueba del Muro:** Derrota a un jefe de rito tras recibir al menos 10 golpes suyos sin morir.

## Devorador

![Devorador](https://lubbock247.github.io/charcaland/img/mods/razas/orc-devourer.png)

Comes carne y pescado crudos sin efectos negativos y sacian como cocinados. Con los rangos, matar te alimenta y te da efectos de combate.

- **Estómago de Hierro**: Carne y pescado crudos sin efectos negativos; sacian como cocinados.
- **Devorar** (Rango 1): Matar a un enemigo te da hambre y saturación. *(Hambre (puntos): 2 · Saturación: 1 · Tiempo mínimo entre usos: 1 s)*
- **Estómago curtido** (Rango 2): Inmune al efecto Hambre.
- **Festín** (Rango 3): Al matar un mob hostil o un jefe ganas al azar Fuerza, Resistencia o Regeneración I tantos segundos como vida máxima tuviera (jefes) o una parte (resto). *(Mobs que no son jefes ×0,5 · Tiempo mínimo entre usos: 15 s)*

**Ritos**

1. **Primera Presa:** Derrota 20 enemigos y caza 20 animales.
2. **Banquete:** Ofrece 16 carnes cocinadas de al menos 3 tipos.
3. **Festín del Jefe:** Derrota a un jefe de rito y ofrece en el altar uno de sus botines.

## Caudillo

![Caudillo](https://lubbock247.github.io/charcaland/img/mods/razas/orc-warlord.png)

Voz del Caudillo (tecla racial 1): elimina los efectos de control de ti y de los aliados cercanos.

- **Voz del Caudillo**: Purga Lentitud, Debilidad, Ceguera, Fatiga, Náusea y Oscuridad en el radio.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Voz del Caudillo: radio (bloques) | 8 | 12 | 12 | 12 |
| Voz del Caudillo: enfriamiento | 60 s | 60 s | 60 s | 40 s |
| Voz del Caudillo: inmunidad posterior | — | — | 4 s | 4 s |

**Ritos**

1. **Compañía de Armas:** Derrota 40 enemigos con un aliado (jugador o mascota) a 12 bloques o menos.
2. **Campamento:** Construye junto al altar (6 bloques) un campamento: 1 fogata, 4 estandartes y 2 camas.
3. **Llamada a las Armas:** Derrota a un jefe de rito con al menos 2 aliados (jugadores o mascotas) a 12 bloques o menos.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 4, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','goblin','Goblin',
':::caja Goblin
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/goblin.png
Vida: 7,5 corazones
Tamaño: −50 %
Subrazas: Jinete de Lobo, Ladrón, Chatarrero
:::
La mitad de alto: muy difícil de golpear y cabe por huecos pequeños. Tiene Suerte y Saqueo racial (cuenta el mayor con el encantamiento). A cambio, mucha menos vida.

# Rasgos

- **Tamaño:** −50 %
- **Vida:** −25 %
- **Suerte:** +1
- **Saqueo racial**: Nivel de Saqueo (cuenta el mayor con el encantamiento).

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Saqueo racial: nivel | 1 | 1 | 2 | 2 |

# Subrazas

## Jinete de Lobo

![Jinete de Lobo](https://lubbock247.github.io/charcaland/img/mods/razas/goblin-wolf_rider.png)

Clic derecho con la mano vacía en tu lobo para montarlo (agachado: sentarlo, como siempre). Con los rangos: tus lobos tienen más vida, el lobo montado muerde a lo que golpeas y regenera mientras lo montas.

- **Jinete**: Montas a tus lobos domesticados (clic derecho con la mano vacía). *(Velocidad del lobo ×1 · Fuerza del salto ×1,6)*
- **Lobos Fuertes** (Rango 1): Tus lobos tienen más vida. *(Vida de tus lobos: 25 %)*
- **Mordisco** (Rango 2): El lobo que montas muerde a lo que golpeas. *(Enfriamiento: 1 s · Alcance (bloques): 3,5)*
- **Vínculo** (Rango 3): El lobo que montas tiene Regeneración. *(Nivel del efecto: II)*

**Ritos**

1. **Cabalgata:** Derrota 30 enemigos montado.
2. **Manada:** Ofrece 32 huesos y 16 carnes cocinadas.
3. **Jinete Inseparable:** Derrota a un jefe de rito montado en tu lobo durante todo el combate sin que muera.

## Ladrón

![Ladrón](https://lubbock247.github.io/charcaland/img/mods/razas/goblin-thief.png)

Mano Larga: al golpear cuerpo a cuerpo puedes robar un objeto del botín de un mob (sin matarlo) o del inventario de un jugador (nunca de la barra rápida ni del kit).

- **Mano Larga**: Probabilidad de robar al golpear cuerpo a cuerpo. *(Enfriamiento por jugador: 30 s · Enfriamiento: 2 s)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Mano Larga: probabilidad contra mobs | 10 % | 15 % | 20 % | 25 % |
| Mano Larga: probabilidad contra jugadores | 5 % | 7 % | 10 % | 12 % |
| Mano Larga: robos por mob | 1 | 1 | 2 | 2 |
| Mano Larga: robos de equipo a mobs | — | — | — | 20 % |
| Mano Larga: robos de equipo a jugadores | — | — | — | 10 % |

**Ritos**

1. **Dedos Ligeros:** Roba con éxito a 30 mobs.
2. **Botín Variado:** Ofrece 64 objetos de botín de mob de al menos 8 tipos.
3. **Atraco Mayor:** Ofrece 3 piezas de equipo de mob (robadas o soltadas por mobs que mataste) y derrota a un jefe de rito.

## Chatarrero

![Chatarrero](https://lubbock247.github.io/charcaland/img/mods/razas/goblin-trapper.png)

Cepo (tecla racial 1): colocas una trampa que no caduca, solo tú la ves y, al primer enemigo que la pise, le hace daño y lo inmoviliza.

- **Cepo**: Trampa que no caduca: al primer enemigo que la pisa le hace daño y lo inmoviliza. Solo la ves tú. *(Contra jugadores ×0,5)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Cepo: trampas a la vez | 1 | 2 | 2 | 3 |
| Cepo: enfriamiento | 20 s | 20 s | 20 s | 12 s |
| Cepo: inmovilización | 3 s | 3 s | 5 s | 5 s |
| Cepo: inmovilización a jefes | 1 s | 1 s | 2 s | 2 s |
| Cepo: daño | 2 HP | 4 HP | 6 HP | 8 HP |

**Ritos**

1. **Cazador de Trampas:** Derrota 20 enemigos atrapados por tu Cepo.
2. **Mecanismos:** Ofrece 4 dispensadores, 4 pistones y 16 hilos.
3. **Presa Atrapada:** Derrota a un jefe de rito inmovilizado por tu Cepo al menos 3 veces.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 5, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','triton','Tritón',
':::caja Tritón
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/triton.png
Vida: 10 corazones
Tamaño: normal
Subrazas: Pescador, Moldeador, Abisal
:::
Respira bajo el agua, nada más rápido, pica sumergido a velocidad normal y ve en la oscuridad bajo el agua. El fuego le hace más daño y en el Nether tiene Debilidad.

# Rasgos

- **Velocidad al nadar:** +50 %
- **Respiración Acuática**: No consumes aire bajo el agua.
- **Criatura del agua**: Picas sumergido a velocidad normal y ves bajo el agua. El fuego te daña más. *(Daño de fuego recibido extra: 30 %)*
- **Lejos del mar**: En el Nether tienes Debilidad. *(Nivel: 1)*

# Subrazas

## Pescador

![Pescador](https://lubbock247.github.io/charcaland/img/mods/razas/triton-fisher.png)

Los peces pican antes y tienes Suerte del Mar racial al pescar; con los rangos, capturas extra, más tesoros y más experiencia.

- **Pesca Experta**: Mejoras al pescar. *(Suerte del Mar racial: 1 · Picos más rápidos: 40 %)*
- **Maestría del Tridente**: Desde Rango 2, el tridente (cuerpo a cuerpo o lanzado) hace un 25 % más de daño.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Pesca Experta: captura extra | — | 25 % | 25 % | 50 % |
| Pesca Experta: tesoro extra | — | — | 5 % | 5 % |
| Pesca Experta: XP de pesca extra | — | — | — | 100 % |

**Ritos**

1. **Pesca de Altura:** Derrota 20 mobs acuáticos.
2. **Gran Captura:** Ofrece 32 peces de 4 tipos y una caña encantada.
3. **Tesoro del Fondo:** Ofrece un objeto de tesoro que hayas pescado y derrota a un jefe de rito.

## Moldeador

![Moldeador](https://lubbock247.github.io/charcaland/img/mods/razas/triton-shaper.png)

Conjuros de agua raciales siempre en la rueda de Iron''s: Hydroshot; Overflow (nivel 3) en Rango 1; Jetstream en Rango 2 y Tidal Grasp en Rango 3. Gastan maná y no sufren el muro de Magia de tu clase. Requiere T.O Magic ''n Extras.

- **Conjuros de Agua**: Nivel de cada conjuro de agua racial (0 = aún no lo tienes). Requiere T.O Magic ''n Extras. *(Hydroshot (nivel): 1)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Conjuros de Agua: overflow (nivel) | — | 3 | 3 | 3 |
| Conjuros de Agua: jetstream (nivel) | — | — | 1 | 1 |
| Conjuros de Agua: tidal Grasp (nivel) | — | — | — | 1 |

**Ritos**

1. **Corriente:** Derrota 30 enemigos que estén en el agua.
2. **Arrecife:** Ofrece 4 esponjas, 8 bloques de coral y 3 cubos de agua.
3. **Marea Viva:** Derrota a un jefe de rito lanzando tus conjuros de agua raciales al menos 3 veces.

## Abisal

![Abisal](https://lubbock247.github.io/charcaland/img/mods/razas/triton-abyssal.png)

Ahogados y guardianes son neutrales contigo salvo que los ataques. Con los rangos: inmunidades bajo el agua, camuflaje y escolta de guardianes.

- **Amigo del Mar**: Ahogados y guardianes neutrales.
- **Hijo del Abismo** (Rango 1): Bajo el agua, inmune a Fatiga de minero, Ceguera y Oscuridad.
- **Camuflaje** (Rango 2): Invisible bajo el agua mientras estás quieto.
- **Escolta** (Rango 3): Los guardianes cercanos atacan a tus enemigos. *(Radio (bloques): 16)*

**Ritos**

1. **Caza en las Profundidades:** Derrota 30 enemigos mientras estás sumergido.
2. **Ofrenda del Océano:** Con el altar bajo el agua, ofrece 16 cristales de prismarina, 8 faroles marinos y 3 conchas de nautilo.
3. **Corte del Abismo:** Derrota a un guardián ancestral, o a un jefe de rito invocado con el altar bajo el agua.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 6, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','infernal','Infernal',
':::caja Infernal
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/infernal.png
Vida: 10 corazones
Tamaño: normal
Subrazas: Nativo, Fundidor, Pirómano
:::
Inmune al fuego y la lava, pero el frío y el agua le hacen más daño y meterse en el agua le quema poco a poco. Con Iron''s Spells tiene conjuros de fuego raciales siempre disponibles, que no sufren el muro de Magia de tu clase. Los golems de hierro lo atacan siempre y los aldeanos le cobran más.

# Rasgos

- **Piel de Brasa**: Inmune al fuego y la lava (no al daño mágico de fuego). La leche no lo quita.
- **Sangre ígnea**: El frío (congelación y conjuros de hielo) y el agua (conjuros de agua de T.O Magic ''n Extras) te hacen más daño. *(Daño de frío recibido extra: 30 % · Daño de agua recibido extra: 30 %)*
- **Llama que se apaga**: Mientras estás en el agua te quemas poco a poco. *(Daño del agua: 1 HP · Intervalo: 2 s)*
- **Conjuros Raciales**: Nivel de cada conjuro de fuego racial (0 = aún no lo tienes). Requiere Iron''s Spells.
- **Marcado**: Golems de hierro siempre hostiles y aldeanos más caros. *(Precio de los aldeanos: +50 % · Radio de golems (bloques): 16)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Conjuros Raciales: disparo de fuego (nivel) | 1 | 2 | 2 | 2 |
| Conjuros Raciales: bomba de magma (nivel) | — | — | 1 | 1 |
| Conjuros Raciales: infierno que resurge (nivel) | — | — | — | 1 |

# Subrazas

## Nativo

![Nativo](https://lubbock247.github.io/charcaland/img/mods/razas/infernal-native.png)

Piglins, brutos y hoglins son neutrales contigo salvo que los ataques. Con los rangos: inmune a Wither, trueques con piglins mejores y Brújula Infernal (tecla racial 1, Rango 3).

- **Nativo del Nether**: Piglins, brutos y hoglins neutrales.
- **Sangre de ceniza** (Rango 1): Inmune a Wither.
- **Trato Infernal** (Rango 2): Probabilidad de que un trueque con piglins dé el doble. *(Probabilidad de doble: 25 %)*
- **Brújula Infernal** (Rango 3): Localiza la fortaleza o el bastión más cercano. *(Enfriamiento: 600 s)*

**Ritos**

1. **Caza Infernal:** Derrota 30 mobs hostiles del Nether (no cuentan piglins ni hoglins).
2. **Comercio Infernal:** Haz 20 trueques con piglins y ofrece 16 cuarzos del Nether.
3. **Rito del Nether:** Derrota a un jefe de rito invocado con el altar en el Nether.

## Fundidor

![Fundidor](https://lubbock247.github.io/charcaland/img/mods/razas/infernal-smelter.png)

Caminas sobre la lava. Con los rangos, los hornos cercanos van más rápido, los minerales que picas salen fundidos y fundes al instante lo que llevas en la mano (tecla racial 1, Rango 3).

- **Caminalava**: Caminas sobre la lava (agacharte te hunde).
- **Calor de Forja** (Rango 1): Los hornos cercanos funcionan más rápido. *(Radio (bloques): 8 · Velocidad de los hornos: +50 %)*
- **Toque fundente** (Rango 2): Los minerales que picas salen fundidos.
- **Golpes Abrasadores**: Desde Rango 2, tus golpes cuerpo a cuerpo prenden al objetivo 2 s.
- **Horno Portátil** (Rango 3): Funde al instante lo que llevas en la mano con combustible del inventario. *(Objetos por uso: 16 · Enfriamiento: 20 s)*

**Ritos**

1. **Combate sobre Lava:** Derrota 20 enemigos mientras estás de pie sobre lava.
2. **Ofrenda de Fundición:** Ofrece 64 lingotes de al menos 3 tipos.
3. **Rito de la Forja:** Derrota a un jefe de rito invocado con el altar a 4 bloques o menos de lava.

## Pirómano

![Pirómano](https://lubbock247.github.io/charcaland/img/mods/razas/infernal-pyromaniac.png)

Tu Disparo de fuego racial atraviesa enemigos. Con los rangos, tu Bomba de magma racial deja un charco de llamas y, al Rango 3, lava que ralentiza. Requiere Iron''s Spells.

- **Fuego Penetrante**: Tu Disparo de fuego racial atraviesa enemigos.
- **Charco de Llamas** (Rango 2): Tu Bomba de magma racial deja llamas que queman a los enemigos. *(Duración: 4 s · Radio (bloques): 2,5 · Quemadura: 3 s)*
- **Charco de Lava** (Rango 3): Tu Bomba de magma racial deja lava que quema y ralentiza a los enemigos. *(Duración: 5 s · Radio (bloques): 2,5 · Quemadura: 3 s · Lentitud a enemigos (nivel): 2)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Fuego Penetrante: enemigos atravesados | 1 | 2 | 2 | 2 |

**Ritos**

1. **Fuego Cruzado:** Derrota 40 enemigos con tus conjuros raciales.
2. **Combustibles:** Ofrece 8 cargas de fuego, 4 bloques de magma y 8 varas de blaze.
3. **Incendio Ritual:** Derrota a un jefe de rito causando al menos el 50 % del daño con conjuros raciales.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 7, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','no-muerto','No-muerto',
':::caja No-muerto
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/undead.png
Vida: 10 corazones
Tamaño: normal
Subrazas: Vampiro, Esqueleto, Espectro
:::
Respira bajo el agua, su hambre está fija y regenera vida constantemente (se corta unos segundos al recibir daño). El sol directo le daña aunque lleve casco, y ni las pociones de curación ni los conjuros le curan.

# Rasgos

- **Respiración Acuática**: No consumes aire bajo el agua.
- **Luz Solar**: El sol directo te daña (ignora la armadura) y anula tu regeneración. *(Daño por segundo: 1)*
- **Hambre Fija**: Tu hambre no sube ni baja y no tienes saturación. *(Hambre (puntos): 10)*
- **Regeneración Muerta**: Regeneras vida constantemente; se corta al recibir daño. *(Curación por segundo: 1 · Corte al recibir daño: 6 s)*
- **Cuerpo Sin Vida**: Las pociones de curación y los conjuros de curación no te curan.

# Subrazas

## Vampiro

![Vampiro](https://lubbock247.github.io/charcaland/img/mods/razas/undead-vampire.png)

Sed: matar te cura y, con los rangos, robas vida con el daño que haces (con un tope por segundo).

- **Sed**: Curación por matar y robo de vida. *(Tope de curación por segundo (HP): 5)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Sed: curación por muerte (HP) | 1 | 1 | 2 | 2 |
| Sed: robo de vida | — | 3 % | 5 % | 7 % |

**Ritos**

1. **Caza Nocturna:** Derrota 30 mobs hostiles de noche o con luz 7 o menos.
2. **Ofrenda de Sangre:** Ofrece 16 polvos de redstone, 8 remolachas y 8 hongos rojos.
3. **Banquete Carmesí:** Derrota a un jefe de rito recuperando al menos 100 HP con Sed durante el combate.

## Esqueleto

![Esqueleto](https://lubbock247.github.io/charcaland/img/mods/razas/undead-skeleton.png)

Los esqueletos son neutrales contigo salvo que los ataques y recibes menos daño de proyectiles. En Rango 3 tu regeneración se corta menos tiempo.

- **Huesos**: Esqueletos neutrales y menos daño de proyectiles.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Huesos: menos daño de proyectiles | 10 % | 20 % | 30 % | 30 % |
| Huesos: corte de la regeneración | 6 s | 6 s | 6 s | 3 s |

**Ritos**

1. **Huesos Rotos:** Recibe 50 impactos de proyectil y derrota 20 enemigos (no cuentan los esqueletos).
2. **Osario:** Ofrece 64 huesos, 32 flechas y 4 bloques de hueso.
3. **Prueba del Fuego Cruzado:** Derrota a un jefe de rito tras recibir al menos 10 proyectiles suyos o de su escolta sin morir.

## Espectro

![Espectro](https://lubbock247.github.io/charcaland/img/mods/razas/undead-specter.png)

No recibes daño de caída y caes despacio (agacharte lo evita). Forma Etérea (tecla racial 1, Rango 1): unos segundos sin poder recibir daño ni atacar; no protege del sol.

- **Ingrávido**: Sin daño de caída y caída lenta.
- **Forma Etérea** (Rango 1): No puedes recibir daño ni atacar.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Forma Etérea: duración | — | 2 s | 3 s | 3 s |
| Forma Etérea: enfriamiento | — | 60 s | 60 s | 40 s |

**Ritos**

1. **Caza en el Aire:** Derrota 20 mobs voladores (phantoms, vexes, blazes, ghasts…).
2. **Ofrenda Etérea:** Ofrece 16 membranas de phantom, 16 plumas y 4 perlas de ender.
3. **Danza Etérea:** Derrota a un jefe de rito usando Forma Etérea al menos 3 veces en el combate.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 8, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','slime','Slime',
':::caja Slime
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/slime.png
Vida: 8,5 corazones
Tamaño: normal
Subrazas: Enjambre, Resorte, Mitótico, Viscoso
:::
No recibe daño de caída, rebota al caer sobre cualquier bloque (agacharse lo evita) y salta casi el triple de alto. A cambio, menos vida y sale despedido más lejos con los golpes.

# Rasgos

- **Vida:** −15 %
- **Altura de salto:** +180 %
- **Cuerpo Elástico**: Sin daño de caída; rebotas al caer al menos 3 bloques y pierdes altura en cada rebote (agacharse lo evita). *(Rebote ×0,8 · Caída mínima para rebotar (bloques): 3)*
- **Cuerpo Blando**: Recibes más retroceso de los golpes. *(Retroceso recibido: +50 %)*

# Subrazas

## Enjambre

![Enjambre](https://lubbock247.github.io/charcaland/img/mods/razas/slime-swarm.png)

Tecla racial 1: te divides en un slime pequeño por corazón (máx. 25) que solo hacen daño por contacto. Cada golpe mata a un slime sin que el daño sobrante pase a otro. Al curarte dividido, aparecen slimes nuevos. Vuelve a pulsar para unirte.

- **Enjambre**: Te divides en slimes pequeños que te siguen; si mueren todos, mueres. *(Slimes máximos: 25 · Distancia máxima (bloques): 32)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Enjambre: slimes por corazón | 1 | 1 | 1 | 2 |
| Enjambre: duración | 10 s | 15 s | 20 s | 30 s |
| Enjambre: enfriamiento | 60 s | 50 s | 40 s | 30 s |
| Enjambre: daño por contacto | 1 HP | 1,5 HP | 1,5 HP | 1 HP |
| Enjambre: velocidad de los slimes | — | — | +25 % | +25 % |

**Ritos**

1. **Primera División:** Derrota 30 enemigos con el contacto de tus slimes pequeños.
2. **Cría de Gelatina:** Ofrece 32 bolas de slime, 4 bloques de slime y 3 pociones de curación.
3. **Marea de Gelatina:** Derrota a un jefe de rito estando dividido, con al menos 6 slimes vivos al final y al menos el 50 % del daño por contacto.

## Resorte

![Resorte](https://lubbock247.github.io/charcaland/img/mods/razas/slime-spring.png)

Agachado, cargas un salto; al saltar sales disparado hacia donde miras (como con Impulso), sin daño de impacto y rebotando sin parar contra suelo, techo y paredes mientras dura la carga (agacharse lo corta).

- **Salto Resorte**: Salto cargado agachado que te dispara hacia donde miras. *(Carga mínima: 0,5 s)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Salto Resorte: carga máxima | 3 s | 3,6 s | 4,2 s | 4,8 s |
| Salto Resorte: potencia | 1 | 1,67 | 2,33 | 3 |
| Salto Resorte: enfriamiento | 10 s | 8 s | 6 s | 5 s |

**Ritos**

1. **Disparado:** Haz 40 lanzamientos con al menos 2 s de carga y derrota 15 enemigos con el choque de un lanzamiento.
2. **Muelles:** Ofrece 8 pistones, 4 pistones pegajosos, 16 bolas de slime y 4 bloques de slime.
3. **Salto de Gigante:** Derrota a un jefe de rito golpeándolo con al menos 3 choques de lanzamiento durante el combate.

## Mitótico

![Mitótico](https://lubbock247.github.io/charcaland/img/mods/razas/slime-mitotic.png)

Aún menos vida, pero al recibir un golpe letal de un enemigo te divides en dos copias de la mitad de tamaño. Agachado junto a tu copia os fusionáis.

- **Vida:** −15 %
- **Mitosis**: Al recibir un golpe letal de un enemigo te divides en dos copias en vez de morir.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Mitosis: vida tras fusionar | — | 20 % | 30 % | 50 % |
| Mitosis: enfriamiento | 75 s | 60 s | 45 s | 30 s |
| Mitosis: tiempo de fusión | 3 s | 3 s | 2 s | 2 s |

**Ritos**

1. **Dos en Uno:** Divídete (por el golpe de un enemigo) y vuelve a fusionarte con tu copia 2 veces.
2. **Molde de Gelatina:** Ofrece 2 objetos iguales de cada uno de 6 tipos distintos de calidad hierro o superior.
3. **Gemelos:** Derrota a un jefe de rito habiéndote dividido durante el combate y fusiónate con tu copia viva al final.

## Viscoso

![Viscoso](https://lubbock247.github.io/charcaland/img/mods/razas/slime-viscous.png)

Agachado contra una pared o una entidad te quedas pegado. En una pared moverte es gratis y solo gasta barra atacar, usar la mano o lanzar un conjuro. Te deslizas despacio por las paredes como por la miel y tus golpes dan Lentitud.

- **Adherencia**: Agachado, te pegas a paredes y entidades. En una pared la barra solo se gasta al atacar, usar la mano o lanzar un conjuro (al agotarse te sueltas y caes); en una entidad se gasta siempre. Hace falta un 25 % de barra para volver a pegarte. *(Te sueltas con un golpe de (HP): 6)*
- **Pared de Miel**: En el aire, te deslizas despacio por las paredes.
- **Golpe Viscoso**: Tus golpes cuerpo a cuerpo dan Lentitud (menos a los jefes).

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Adherencia: tiempo de barra | 4 s | 6 s | 8 s | 12 s |
| Golpe Viscoso: nivel del efecto | I | I | II | II |
| Golpe Viscoso: duración de la lentitud | 2 s | 3 s | 3 s | 4 s |

**Ritos**

1. **Pegajoso:** Escala 200 bloques pegado a paredes y pégate a 10 entidades distintas.
2. **Savia y Miel:** Ofrece 8 bloques de miel, 16 botellas de miel, 16 bolas de slime y 8 telarañas.
3. **Garrapata:** Derrota a un jefe de rito habiendo estado pegado a él al menos 10 s en total.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 9, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','draconido','Dracónido',
':::caja Dracónido
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/draconid.png
Vida: 10 corazones
Tamaño: normal
Subrazas: De Fuego, De Hielo, Eléctrico, Venenoso, Ácido, De Agua
:::
Descendiente de dragones: resiste el daño de su elemento y escupe un aliento de ese elemento (tecla racial 1), que gasta maná y no sufre el muro de Magia de tu clase. Los dragones salvajes de su elemento (Ice and Fire) no lo atacan si no los provoca. Consume más hambre.

# Rasgos

- **Más hambre**: Consumes más hambre. *(Hambre extra: 25 %)*
- **Aliento**: Cono canalizado de tu elemento (tecla racial 1). Gasta maná y no sufre el muro de Magia. *(Maná por segundo: 10)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Aliento: alcance (bloques) | 4 | 5 | 6 | 8 |
| Aliento: daño por segundo | 3 | 4 | 4,7 | 6 |
| Aliento: canalización máxima | 2,5 s | 3,5 s | 3,8 s | 4,5 s |
| Aliento: enfriamiento | 16 s | 13,3 s | 13,3 s | 10,6 s |

# Subrazas

## Dracónido de Fuego

![Dracónido de Fuego](https://lubbock247.github.io/charcaland/img/mods/razas/draconid-fire.png)

Resistes el fuego y tu aliento prende a los enemigos. Los dragones de fuego salvajes no te atacan si no los provocas.

- **Escamas**: Menos daño de tu elemento. *(Tope: 80 %)*
- **Sangre de Dragón**: Las criaturas salvajes de tu elemento (dragones, serpientes marinas, gorgonas o hidras de Ice and Fire) no te atacan si no las provocas. *(Radio (bloques): 32)*
- **Aliento de Fuego**: Tu aliento prende al objetivo. *(Quemadura: 3 s)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Escamas: reducción de daño | 20 % | 30 % | 40 % | 50 % |

**Ritos**

1. **Aliento Ardiente:** Derrota 30 enemigos con tu aliento.
2. **Brasas:** Ofrece 8 varas de blaze, 16 carbones vegetales y 4 cubos de lava.
3. **Hoguera del Dragón:** Con el altar en el Nether, derrota a un jefe de rito causando al menos el 50 % del daño con el aliento.

## Dracónido de Hielo

![Dracónido de Hielo](https://lubbock247.github.io/charcaland/img/mods/razas/draconid-ice.png)

Resistes el hielo y la congelación y tu aliento ralentiza. Los dragones de hielo salvajes no te atacan si no los provocas.

- **Escamas**: Menos daño de tu elemento. *(Tope: 80 %)*
- **Sangre de Dragón**: Las criaturas salvajes de tu elemento (dragones, serpientes marinas, gorgonas o hidras de Ice and Fire) no te atacan si no las provocas. *(Radio (bloques): 32)*
- **Aliento de Hielo**: Tu aliento ralentiza. *(Duración de la lentitud: 3 s)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Escamas: reducción de daño | 30 % | 45 % | 60 % | 75 % |
| Aliento de Hielo: nivel del efecto | I | I | II | II |

**Ritos**

1. **Aliento Gélido:** Derrota 30 enemigos con tu aliento.
2. **Escarcha:** Ofrece 64 bloques de nieve, 16 de hielo compacto y 4 de hielo azul.
3. **Invierno Eterno:** Con el altar en un bioma nevado o helado, derrota a un jefe de rito causando al menos el 50 % del daño con el aliento.

## Dracónido Eléctrico

![Dracónido Eléctrico](https://lubbock247.github.io/charcaland/img/mods/razas/draconid-lightning.png)

Resistes el rayo y el rayo de tu aliento salta a enemigos cercanos. Los dragones eléctricos salvajes no te atacan si no los provocas.

- **Escamas**: Menos daño de tu elemento. *(Tope: 80 %)*
- **Sangre de Dragón**: Las criaturas salvajes de tu elemento (dragones, serpientes marinas, gorgonas o hidras de Ice and Fire) no te atacan si no las provocas. *(Radio (bloques): 32)*
- **Aliento de Tormenta**: El rayo de tu aliento salta a enemigos cercanos. *(Daño del salto: 50 %)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Escamas: reducción de daño | 30 % | 45 % | 60 % | 75 % |
| Aliento de Tormenta: saltos del rayo | — | 1 | 1 | 2 |

**Ritos**

1. **Aliento de Tormenta:** Derrota 30 enemigos con tu aliento (cuentan los saltos del rayo).
2. **Pararrayos:** Ofrece 4 pararrayos, 32 lingotes de cobre y 16 de redstone.
3. **Tormenta Ritual:** Invoca un jefe de rito durante una tormenta, con el altar a cielo abierto, y derrótalo causando al menos el 50 % del daño con el aliento.

## Dracónido Venenoso

![Dracónido Venenoso](https://lubbock247.github.io/charcaland/img/mods/razas/draconid-poison.png)

Resistes el daño tóxico (inmune a Veneno desde Rango 2) y tu aliento envenena. Las gorgonas salvajes no te atacan si no las provocas.

- **Escamas**: Menos daño de tu elemento. *(Tope: 80 %)*
- **Sangre de Dragón**: Las criaturas salvajes de tu elemento (dragones, serpientes marinas, gorgonas o hidras de Ice and Fire) no te atacan si no las provocas. *(Radio (bloques): 32)*
- **Aliento Tóxico**: Tu aliento envenena (a los no-muertos, Lentitud).
- **Sangre Tóxica** (Rango 2): Inmune al efecto Veneno.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Escamas: reducción de daño | 30 % | 45 % | 60 % | 75 % |
| Aliento Tóxico: nivel del efecto | I | I | II | II |
| Aliento Tóxico: veneno | 4 s | 5 s | 6 s | 8 s |

**Ritos**

1. **Aliento Tóxico:** Derrota 30 enemigos envenenados por tu aliento (no cuentan los no-muertos).
2. **Antídoto:** Ofrece 16 ojos de araña, 4 pociones de veneno, 8 patatas venenosas y 4 peces globo.
3. **Ponzoña Mortal:** Derrota a un jefe de rito aplicándole Veneno con tu aliento al menos 5 veces.

## Dracónido Ácido

![Dracónido Ácido](https://lubbock247.github.io/charcaland/img/mods/razas/draconid-acid.png)

Resistes el ácido, la comida no te sienta mal y tu aliento corroe la armadura del objetivo. Las hidras salvajes no te atacan si no las provocas.

- **Escamas**: Menos daño de tu elemento. *(Tope: 80 %)*
- **Sangre de Dragón**: Las criaturas salvajes de tu elemento (dragones, serpientes marinas, gorgonas o hidras de Ice and Fire) no te atacan si no las provocas. *(Radio (bloques): 32)*
- **Aliento Ácido**: Tu aliento aplica Corrosión: menos armadura y dureza. *(Duración de la corrosión: 5 s)*
- **Estómago Ácido**: Inmune al efecto Hambre y a los efectos negativos de la comida.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Escamas: reducción de daño | 30 % | 45 % | 60 % | 75 % |
| Aliento Ácido: armadura que quita la corrosión | −10 % | −15 % | −20 % | −30 % |

**Ritos**

1. **Corrosión:** Derrota 30 enemigos con armadura corroídos por tu aliento.
2. **Alquimia Corrosiva:** Ofrece 4 pociones de Daño, 16 ojos de araña y 16 bolas de slime.
3. **Fundir Hierro:** Derrota a un jefe de rito aplicándole Corrosión al menos 5 veces.

## Dracónido de Agua

![Dracónido de Agua](https://lubbock247.github.io/charcaland/img/mods/razas/draconid-water.png)

Resistes el agua y el ahogamiento, aguantas el triple de aire (respiras bajo el agua desde Rango 2) y tu aliento empuja y apaga el fuego. Las serpientes marinas salvajes no te atacan si no las provocas.

- **Escamas**: Menos daño de tu elemento. *(Tope: 80 %)*
- **Sangre de Dragón**: Las criaturas salvajes de tu elemento (dragones, serpientes marinas, gorgonas o hidras de Ice and Fire) no te atacan si no las provocas. *(Radio (bloques): 32)*
- **Aliento de Agua**: Tu aliento empuja y apaga el fuego. *(Empuje del aliento: 1)*
- **Branquias**: Tu aire dura más. *(Aire ×3)*
- **Respiración Acuática** (Rango 2): No consumes aire bajo el agua.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Escamas: reducción de daño | 30 % | 45 % | 60 % | 75 % |
| Velocidad al nadar | — | +15 % | +15 % | +25 % |

**Ritos**

1. **Aliento del Mar:** Derrota 30 enemigos con tu aliento, 10 de ellos estando tú sumergido.
2. **Ofrenda de la Marea:** Ofrece 16 peces de al menos 3 tipos, 32 algas y 8 pociones de respiración acuática.
3. **Corte del Océano:** Con el altar bajo el agua (al menos 3 bloques de profundidad), derrota a un jefe de rito causando al menos el 50 % del daño con el aliento.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 10, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','centauro','Centauro',
':::caja Centauro
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/centaur.png
Vida: 10 corazones
Tamaño: normal
Subrazas: Pegaso, Unicornio, Guerrero
:::
Cuerpo de caballo: acelera poco a poco al correr en línea recta y, por encima del 40 % de su velocidad máxima, embiste a lo que choca (pierde velocidad al hacerlo). Salto cargado como el del caballo (mantén saltar) y un aliado puede montarse encima. No cabe por huecos de 1 bloque y no monta animales ni barcas.

# Rasgos

- **Cuerpo de Caballo**: Aceleración, embestida, salto cargado y pasajeros aliados. *(Embestida desde: 40 % · Velocidad perdida al embestir: 75 % · Velocidad por pasajero: −10 % · Caída sin daño (bloques): 6)*
- **Sin Montura**: No puedes montar animales ni barcas.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Cuerpo de Caballo: velocidad máxima racial | +40 % | +45 % | +50 % | +55 % |
| Cuerpo de Caballo: tiempo hasta el máximo | 5 s | 4,3 s | 3,7 s | 3 s |
| Cuerpo de Caballo: embestida máxima | 6 HP | 8 HP | 10 HP | 13 HP |
| Cuerpo de Caballo: empuje de la embestida (bloques) | 4 | 5 | 6 | 7 |
| Cuerpo de Caballo: carga del salto | 1 s | 0,9 s | 0,75 s | 0,6 s |
| Cuerpo de Caballo: pasajeros | 1 | 1 | 2 | 2 |

# Subrazas

## Pegaso

![Pegaso](https://lubbock247.github.io/charcaland/img/mods/razas/centaur-pegasus.png)

Al caer desde lo alto planeas despacio y sin daño; con los rangos, desde menos altura, con control en el aire y un aleteo.

- **Alas**: Al caer desde lo alto planeas sin daño.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Alas: planeas desde (bloques) | 8 | 6 | 4 | 3 |
| Alas: control en el aire | — | — | Sí | Sí |
| Alas: enfriamiento del aleteo | — | — | — | 20 s |

**Ritos**

1. **Cabalgata Alada:** Derrota 20 enemigos con la embestida y haz 20 caídas lentas desde al menos 8 bloques.
2. **Plumaje:** Ofrece 64 plumas, 16 membranas de phantom y 8 cohetes de fuegos artificiales.
3. **Cima del Mundo:** Con el altar a una altura de 150 o más, derrota a un jefe de rito planeando al menos 3 veces durante el combate.

## Unicornio

![Unicornio](https://lubbock247.github.io/charcaland/img/mods/razas/centaur-unicorn.png)

Tus aliados cercanos regeneran maná más rápido, recibes más curación de pociones y conjuros y tu cuerno embiste más fuerte.

- **Aura de Maná**: Los aliados cercanos regeneran maná más rápido (a ti no te afecta). *(Regeneración de maná de aliados: +35 %)*
- **Bendecido**: Recibes más curación de pociones y conjuros. *(Curación recibida: +30 %)*
- **Cuerno**: Tu embestida hace más daño.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Aura de Maná: radio (bloques) | 8 | 10 | 12 | 16 |
| Cuerno: daño de embestida | +25 % | +33 % | +40 % | +50 % |

**Ritos**

1. **Cuerno de Plata:** Derrota 30 enemigos con la embestida.
2. **Ofrenda Lunar:** Ofrece 4 manzanas doradas, 8 fragmentos de amatista, 16 lingotes de oro y 8 flores de al menos 4 tipos.
3. **Aura Radiante:** Derrota a un jefe de rito con al menos 2 aliados (jugadores o mascotas) dentro de tu aura y causando al menos el 40 % del daño con la embestida.

## Guerrero

![Guerrero](https://lubbock247.github.io/charcaland/img/mods/razas/centaur-warrior.png)

Con al menos el 40 % de tu velocidad máxima atacas sin frenarte (Epic Fight) y haces más daño cuerpo a cuerpo cuanto más rápido vas. Embestir te frena menos.

- **Galope de Guerra**: Daño cuerpo a cuerpo según tu velocidad; embestir te frena menos.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Galope de Guerra: bonus de daño | 20 % | 30 % | 40 % | 50 % |
| Galope de Guerra: velocidad perdida al embestir | 60 % | 50 % | 40 % | 30 % |

**Ritos**

1. **Carga de Guerra:** Derrota 30 enemigos con ataques (cuerpo a cuerpo, flechas o conjuros) a al menos el 40 % de tu velocidad máxima.
2. **Panoplia:** Ofrece una armadura de hierro completa, 1 arma de hierro, 8 cueros y 16 lingotes de hierro.
3. **Galope Ininterrumpido:** Derrota a un jefe de rito encadenando al menos 10 golpes (cuerpo a cuerpo, flechas o conjuros) sin bajar del 40 % de tu velocidad.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 11, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','coloso','Coloso',
':::caja Coloso
Imagen: https://lubbock247.github.io/charcaland/img/mods/razas/colossus.png
Vida: 20 corazones
Tamaño: +100 %
Subrazas: Porteador, Titán
:::
El doble de grande y el doble de vida (sin tope). Rompe bloques en un cubo de 2×2×2 (agachado, de uno en uno) y su alcance, paso, salto y caída segura crecen con su tamaño. A cambio: más hambre, no nada (se hunde), los mobs lo detectan desde más lejos, pisa los cultivos y no puede montar animales ni barcas.

# Rasgos

- **Tamaño:** +100 %
- **Vida:** +100 %
- **Altura de salto:** +100 %
- **Distancia a la que te detectan los mobs:** +50 %
- **Altura de paso:** +0,6 bloques
- **Alcance con bloques:** +1,5 bloques
- **Alcance en combate:** +1,5 bloques
- **Más hambre**: Consumes más hambre. *(Hambre extra: 50 %)*
- **Manos de Gigante**: Rompes bloques en un cubo (agachado, de uno en uno). Nunca contenedores. *(Lado del área de rotura (bloques): 2)*
- **Peso de Piedra**: No puedes nadar: te hundes y caminas por el fondo.
- **Pisotón**: Rompes los cultivos al pisarlos (agachado no).
- **Sin Montura**: No puedes montar animales ni barcas.
- **Zancada**: Aguantas caídas más altas sin daño. *(Caída sin daño (bloques): 6)*

# Subrazas

## Porteador

![Porteador](https://lubbock247.github.io/charcaland/img/mods/razas/colossus-porter.png)

Llevas un cinturón de cofres, hornos y mesas que usas mientras caminas (tecla racial 1; tus aliados lo abren agachados con clic derecho sobre ti), y tus aliados pueden montarse encima de ti. Algo más lento, y más con pasajeros.

- **Velocidad:** −10 %
- **Cinturón**: Bloques funcionales que llevas encima y pasajeros aliados.

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Cinturón: huecos del cinturón | 3 | 4 | 5 | 6 |
| Cinturón: pasajeros | 1 | 1 | 2 | 2 |
| Cinturón: velocidad por pasajero | −5 % | −5 % | −5 % | — |

**Ritos**

1. **Carga a Cuestas:** Derrota 30 enemigos con al menos 3 huecos del cinturón ocupados.
2. **Cinturón de Cuero:** Ofrece 4 cofres, 2 hornos, 1 mesa de crafteo, 16 cueros y 16 lingotes de hierro.
3. **Caravana:** Derrota a un jefe de rito con un aliado montado sobre ti o tus mascotas e invocaciones causando al menos el 25 % del daño.

## Titán

![Titán](https://lubbock247.github.io/charcaland/img/mods/razas/colossus-titan.png)

Crecer (tecla racial 1): duplicas otra vez tu tamaño con una segunda barra de vida, rompes en 3×3×3 y la tierra tiembla a cada paso.

- **Crecer**: Duplicas tu tamaño con una segunda barra de vida. *(Lado del área de rotura (bloques): 3 · Caída sin daño (bloques): 12)*

| Por rango | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Crecer: duración | 30 s | 42 s | 51 s | 60 s |
| Crecer: enfriamiento | 135 s | 120 s | 105 s | 90 s |
| Crecer: segunda barra de vida | 40 % | 55 % | 70 % | 80 % |

**Ritos**

1. **Pisadas Pesadas:** Derrota 20 enemigos y rompe 200 bloques con la rotura de área (de pie).
2. **Piedra sobre Piedra:** Ofrece 4 bloques de hierro, 8 obsidianas, 64 adoquines y 1 yunque.
3. **Rugido de Titán:** Derrota a un jefe de rito con la forma Titán activa y causa al menos el 50 % del daño en esa forma.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='razas'), 12, NULL);

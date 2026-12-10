-- Wiki de Mods (10-12-2026): fuera «Expansiones de Dominio» (copia en ../copia-mods-wiki-2026-12-10.json),
-- dentro «Lubbock's Item N' Extra» (objetos) y «Lubbock's Block N' Extra» (bloques y castillo).
-- Aplicar desde api/: npx wrangler d1 execute charcaland --remote --file=mods-lubbock.sql

DELETE FROM paginas WHERE seccion='mods' AND id IN (1,6,7,8,9,10,11,12,13,14);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden) VALUES
('mods','','lubbocks-item-n-extra','Lubbock''s Item N'' Extra',
':::caja Lubbock''s Item N'' Extra
Tipo: Mod propio de Charcaland
Versión: Minecraft 1.20.1 (Forge)
Necesita: Iron''s Spells ''n Spellbooks, Curios
:::
Armas, bastones, conjuros, charms y amuletos hechos para este servidor. Los bloques del mismo mod están en [[Lubbock''s Block N'' Extra]].

- [[Armas]]
- [[Bastones y conjuros]]
- [[Charms]]
- [[Amuletos y mejoras]]
- [[Otros objetos]]', NULL, 10);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden) VALUES
('mods','','armas','Armas',
'# Chaos Blade

:::caja Chaos Blade
Tipo: Espada de dos manos
Daño: 10
Habilidad: Blood Crash (clic derecho o Control + 1)
:::
Espada de sangre. Cada pocos golpes gana una **carga de sangre** (hasta 3) que roba vida al golpear. **Blood Crash** gasta las cargas: salta hacia delante, rompe el suelo al caer y lanza tajos de sangre a los enemigos cercanos. Con algo en la otra mano hace la mitad de daño. Funciona con y sin Epic Fight.

Receta: calavera del Wither, Blood Heart, Sword Fragment y 2 bloques de hueso.

# Alabarda del León

:::caja Alabarda del León
Tipo: Alabarda de dos manos
Daño: 11
Alcance: +1 bloque
Habilidades: Barrido (Control + 1), Rugido (Control + 2)
:::
- **Barrido del León:** golpe en arco por delante que tumba a los enemigos y suelta una onda dorada que avanza 8 bloques y ralentiza. Espera de 12 s.
- **Rugido del León:** anillo dorado desde los pies que aturde a los enemigos y da Fuerza I a ti y a tus aliados. Espera de 30 s.

Receta: lingote de Eredita, Núcleo de Fuego Mejorado, diamantes y Barras Arcanas. El lingote de Eredita sale de 2 diamantes y 2 lingotes de oro.

# Arco de Dragón

:::caja Arco de Dragón
Tipo: Arco
Munición: Flecha de Dragón y flechas normales
Conjuro: Disparo Dragón
:::
Arco enorme que se apoya en el suelo. La **Flecha de Dragón** hace más daño que la normal. El conjuro **Disparo Dragón** marca un enemigo con una flecha: si acierta, subes al cielo y disparas una flecha que cae como un rayo y hace el triple de daño.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='lubbocks-item-n-extra'), 1),

('mods','','bastones-y-conjuros','Bastones y conjuros',
'# Bastones

:::caja Bastón de la Naturaleza
Tipo: Bastón de Iron''s
Bonus: maná y poder natural
:::
Los animales pasivos cercanos te siguen como si llevaras trigo.

:::caja Báculo de Fuego
Tipo: Bastón de Iron''s
Bonus: +100 de maná, +20 % de poder de fuego, +10 % de resistencia mágica
Conjuro: Star Flare
:::
**Star Flare:** un círculo de fuego crece donde apuntas durante 9 s; al acabar cae un rayo, explota, prende lo que arde y deja el suelo quemado un minuto. Solo se lanza con el báculo.

:::caja Báculo Sagrado
Tipo: Bastón de Iron''s
Bonus: +100 de maná, +20 % de poder sagrado, +10 % de resistencia mágica
Conjuro: Holy Ground
:::
**Holy Ground:** subes en cruz y dibujas un círculo sagrado de 8 bloques. Al acabar, tú y tus aliados de dentro os curáis del todo, no bajáis de medio corazón durante 10 s y tenéis Regeneración 10 durante 20 s. Tres golpes lo cortan.

# Conjuros

- **Judgment** (sagrado): una espada de luz cae del cielo sobre la runa del objetivo.
- **Bubble Prison** (naturaleza): una burbuja atrapa al objetivo; sale a clics o con teletransporte.
- **Glacial Spires** (hielo): runas bajo los enemigos y pinchos de hielo que los ralentizan.
- **Blood Shackles** (sangre): ata al objetivo de rodillas con cadenas de sangre.
- **Grimorio del Conocimiento** (Ender, solo desde pergamino): crea un grimorio de 8 huecos con conjuros propios de cada jugador, como un cofre de Ender. Su versión Mayor da además maná, resistencia mágica y lanzamiento más rápido.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='lubbocks-item-n-extra'), 2),

('mods','','charms','Charms',
'Van en la ranura **Mejora arcana**. Dos de la misma flecha o conjuro ocupan más sitio.

# Flecha Mágica (Ender)

- **Quick-Ender Arrow:** disparo rápido.
- **Triple-Ender Arrow:** 3 flechas.
- **Giant-Ender Arrow:** una flecha enorme.
- **Homing-Ender Arrow:** las flechas persiguen al enemigo.

# Flecha de Fuego

- **Quick-Fire Arrow**, **Triple-Fire Arrow**.
- **Explosive-Fire Arrow:** explota sin romper bloques.
- **Melting-Fire Arrow:** quita la resistencia al fuego.

# Flecha Venenosa

- **Quick-Venom Arrow**, **Triple-Venom Arrow**.
- **Slowing-Venom Arrow:** lentitud.
- **Sickening-Venom Arrow:** náusea.

# Blood Needles y Wither Skull

- **Needle Swarm**, **Needle Burst**, **Charged Needles**.
- **Three-Headed Skull:** 3 calaveras.
- **Blue Wither Skull:** calavera azul.
- **Homing Wither Skull:** la calavera persigue.

Al cargar una flecha con charm aparece un arco de energía del color de su familia.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='lubbocks-item-n-extra'), 3),

('mods','','amuletos-y-mejoras','Amuletos y mejoras',
'Todo va en la ranura **Mejora arcana** (5 huecos).

| Objeto | Efecto |
|---|---|
| Amuleto de Vida | +1 corazón |
| Amuleto de Armadura | Menos daño recibido, un poco más lento (máx. 2) |
| Amuleto de Velocidad | Más velocidad |
| Amuleto del Filo Lejano | El arma cuerpo a cuerpo hace un 25 % menos, pero cada ataque lanza un tajo a distancia (solo 1) |
| Amuleto de Experiencia | +50 % de experiencia de las bolas (máx. 3) |
| Flechas de fuego, slime, hielo o venenosas | Las flechas del arco queman, ralentizan, congelan o envenenan (solo una) |', (SELECT id FROM paginas WHERE seccion='mods' AND slug='lubbocks-item-n-extra'), 4),

('mods','','otros-objetos','Otros objetos',
'- **Manzana Maldita:** te deja a medio corazón, pero llena el maná, recarga todos los conjuros y da Velocidad I.
- **Runa Eterna:** en el yunque, con 30 niveles, hace irrompible un objeto. Sale en los cofres de los bastiones.
- **Núcleos:** de la Naturaleza, Ender, Fuego, Veneno, Sangre, Wither y Sagrado, y sus versiones mejoradas. Son materiales de las recetas.
- **Barra Arcana**, **Sword Fragment**, **Blood Heart**, **Lingote de Eredita** y **Punta de Flecha:** materiales.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='lubbocks-item-n-extra'), 5);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden) VALUES
('mods','','lubbocks-block-n-extra','Lubbock''s Block N'' Extra',
':::caja Lubbock''s Block N'' Extra
Imagen: https://lubbock247.github.io/charcaland/img/mods/castillo_aerea.png
Tipo: Mod propio de Charcaland
Versión: Minecraft 1.20.1 (Forge)
Pestaña: Bloques N'' Extras
:::
Los bloques del mismo mod que [[Lubbock''s Item N'' Extra]], y el castillo de Charcaland.

- [[Bloques]]
- [[Castillo]]', NULL, 20);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden) VALUES
('mods','','bloques','Bloques',
'# Cuarzo de colores

16 colores, cada uno con **bloque, losa, escaleras y muro**. Losas, escaleras y muros también salen en el cortapiedras.

# Piedra rosada y piedra blanca

Ladrillos, ladrillos cincelados, losa, escaleras, muro y botón. La rosada tiene además trampilla.

# Calcita

Losa y escaleras.

# Madera pálida

Tronco, madera, tronco y madera descortezados, tablones, escaleras, losa, valla, puerta de valla, puerta, trampilla, botón, placa de presión, cartel y cartel colgante. El tronco pálido sale de cualquier tronco y cuarzo.

# Estantes

Uno por cada madera (roble, abeto, abedul, jungla, acacia, roble oscuro, mangle, cerezo, bambú, carmesí, distorsionada y pálida). Son de adorno. Receta: 6 troncos descortezados.

# Bloques del castillo

- **Ventana de cielo:** desde un lado se ve un cielo pintado.
- **Nieve eterna:** capa de nieve que no se derrite. Solo en creativo.
- **Cama invisible:** dos marcas invisibles que sirven de cama. Solo en creativo.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='lubbocks-block-n-extra'), 1),

('mods','','castillo','Castillo',
':::caja Castillo de Charcaland
Imagen: https://lubbock247.github.io/charcaland/img/mods/castillo_frente.png
Tamaño: 129 × 165 bloques, 28 de alto
Comandos: /spawn-castle, /control-z
Permiso: operadores
:::
El castillo no aparece solo en el mundo: lo coloca un operador.

- **/spawn-castle** pone el castillo con la entrada donde estás, hacia donde miras. Antes limpia el terreno.
- **/control-z** deshace el último castillo y deja lo que había.

![Castillo desde la derecha](https://lubbock247.github.io/charcaland/img/mods/castillo_frente_derecha.png)
![Castillo por detrás](https://lubbock247.github.io/charcaland/img/mods/castillo_detras.png)', (SELECT id FROM paginas WHERE seccion='mods' AND slug='lubbocks-block-n-extra'), 2);

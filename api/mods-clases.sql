-- Wiki de Mods (19-12-2026): clases de «Rolflin's Rites & Paths» 1.0.0-beta, del modpack Charcaland Navidad.
-- Textos sacados de los datos del propio mod. Las imágenes están en ../img/mods/clases/.
-- Aplicar una sola vez desde api/: npx wrangler d1 execute charcaland --remote --file=mods-clases.sql

UPDATE paginas SET contenido = replace(contenido, '- [[Razas]]: las 12 razas, sus 39 subrazas y sus ritos.', '- [[Razas]]: las 12 razas, sus 39 subrazas y sus ritos.
- [[Clases]]: las 11 clases, sus 33 subclases, sus ramas y sus habilidades.') WHERE seccion='mods' AND slug='rolflins-rites-and-paths';

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','clases','Clases',
'Además de la raza, cada jugador elige una **clase**. La clase decide cómo combates, y la **subclase** la especializa.

# Las clases

| Clase | Subclases |
|---|---|
| [[Bárbaro]] | Indestructible, Berserker Suicida, Huésped de la Plaga |
| [[Bardo]] | Cantor de Guerra, Encantador, Juglar |
| [[Clérigo]] | Ángel, Mártir, Intercesor |
| [[Druida]] | Círculo de la Luna, Forma Sobrenatural, Escultor |
| [[Ingeniero]] | Pistolero, Artillero, Artificiero |
| [[Mago]] | Cronomante, Elementalista, Mago de Batalla |
| [[Monje]] | Danza Aérea, Palma Pesada, Fusión Elemental |
| [[Paladín]] | Protector, Cruzado, Juggernaut de Carga |
| [[Ranger]] | Maestro de Bestias, Flecha Garfio, Francotirador |
| [[Pícaro]] | Cambiarrostros, Ilusionista de Sombras, Hoja Arcana |
| [[Maestro del Giro]] | Energía del Caballo, Visión de Escaneo, Trampero de Giro |

# Cómo se sube

- El **libro de clases** se abre con su tecla (Controles, apartado «Rolflin''s Rites & Paths», «Abrir el libro de clases»).
- Puedes tener hasta **40 puntos de clase**. Se consiguen comprándolos con experiencia abajo del árbol, con el **Libro de Conocimiento** (clic derecho: +1 punto) o derrotando por primera vez a un jefe.
- Cada clase tiene **5 ramas** de 10 niveles. Cada nivel cuesta 1 punto. Al llenar una rama eliges uno de sus dos perks.
- El **Nivel Total** es la suma de tus puntos en las ramas. Al llegar a ciertos Niveles Totales ganas las habilidades de la clase.
- La **subclase** sube del nivel 1 al 10, pero necesita puntos de clase base: no puede adelantarse a tu clase.
- Las habilidades activas se usan con las teclas «Habilidad 1» a «Habilidad 4».

# Reiniciar

- **Reiniciar clase** o **Reiniciar subclase** en el libro: te devuelve la experiencia gastada menos una parte. No se puede hacer en combate.
- El **Libro de Olvido** (clic derecho) reinicia la clase y la subclase sin perder nada.

# Muros

Cada clase tiene **muros**: penalizaciones con lo que no es lo suyo (magia, arco, armas ligeras o pesadas, armadura, escudos, pólvora, esferas o escuelas de magia concretas). Unos crecen con tus puntos de clase; otros se aplican completos desde que eliges la clase.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='rolflins-rites-and-paths'), 2, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','barbaro','Bárbaro',
':::caja Bárbaro
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/barbarian.png
Papel: Cuerpo a cuerpo, Daño
Equipo inicial: Hacha de hierro
Subclases: Indestructible, Berserker Suicida, Huésped de la Plaga
:::
Guerrero sin armadura con armas pesadas. Cuanta menos vida tiene, más daño hace, y sus críticos son los más fuertes. Llevar cualquier pieza de armadura apaga su defensa natural, salvo los arneses bárbaros (su equipo de clase).

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −60 % | Crece con tus puntos |
| Arco | −45 % | Crece con tus puntos |
| Armas ligeras | −45 % | Crece con tus puntos |
| Armadura | −25 % | Crece con tus puntos |
| Pólvora | −60 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

# Habilidades

- **Sed de Sangre** (Nivel Total 5): Cada vez que matas a un enemigo recuperas parte de tu vida máxima.
- **Embestida** (Nivel Total 15): Cargas en línea recta y chocas con el primer enemigo: recibe un daño bajo, sale empujado y queda aturdido, y tú rebotas.
- **Furia Berserker** (Nivel Total 30): Durante unos segundos atacas más rápido y más fuerte, pero también recibes más daño. Al activarla debilitas a los enemigos cercanos y tu grito hace huir a los mobs normales.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Furia

Furia de Heridas: haces más daño cuanta más vida te falte.

- **Furia Desatada**: Aún más daño cuanta menos vida tienes, sin tope, pero te curas mucho menos de todas las fuentes.
- **Furia Templada**: Algo menos de daño por la vida perdida, pero te curas más cuanto más herido estás.

## Brutalidad

Tus golpes críticos hacen mucho más daño. Con la rama llena, el daño que sobra de un crítico que mata salta al enemigo más cercano.

- **Golpe Demoledor**: Críticos mucho más fuertes pero menos frecuentes.
- **Golpe Constante**: Críticos mucho más frecuentes pero más flojos.

## Piel de Hierro

Sin armadura puesta, ganas armadura, dureza y velocidad de movimiento.

- **Piel Reforzada**: Más armadura y dureza sin armadura, pero eres más lento.
- **Piel Ligera**: Menos armadura y dureza sin armadura, pero eres más rápido.

## Estampida

Embestida llega más lejos y se recarga antes. Latente hasta tener Embestida.

- **Carga Imparable**: Embestida atraviesa a los enemigos y golpea a todos con menos daño, sin aturdir.
- **Carga Demoledora**: Embestida aturde el doble y termina con una onda de daño, pero tarda más en recargarse.

## Curtido

Recibes menos daño de caídas, fuego y explosiones, y gastas menos hambre.

- **Carnívoro**: La carne te sacia el doble, pero no puedes comer nada que no sea carne.
- **Aguante**: Al bajar de cierta vida recibes menos daño unos segundos. Te curas algo menos.

# Subclases

## Indestructible

![Indestructible](https://lubbock247.github.io/charcaland/img/mods/clases/sub-indestructible.png)

Más vida y la Apuesta con la Muerte: ante un golpe mortal se lanza una moneda; con el anj sobrevives (70 % la primera vez, luego 50 %).

## Berserker Suicida

![Berserker Suicida](https://lubbock247.github.io/charcaland/img/mods/clases/sub-suicidal_berserker.png)

Frenesí: cada muerte en poco tiempo suma una carga (hasta 5) que da velocidad de ataque y robo de vida. Mientras dura no puedes bloquear con escudo ni comer.

## Huésped de la Plaga

![Huésped de la Plaga](https://lubbock247.github.io/charcaland/img/mods/clases/sub-plague_corruptor.png)

Lleva un parásito dentro, con su propia hambre: cada muerte lo sacia y se vacía con el tiempo. Saciado, sus golpes llegan más lejos, roban vida y contagian la Plaga; hambriento, el parásito le muerde pero pega más fuerte. Puede soltarlo sobre un aliado (simbiosis), un enemigo (lo roe) o un animal (cría larvas). Inmune a hambre, veneno y wither.

- **Soltar el Parásito** (nivel de subclase 1): El parásito salta a la criatura que miras. Con un aliado hace simbiosis: sus golpes roban vida, pero pasa más hambre. A un enemigo lo roe: le quita vida y hambre y lo ves a través de las paredes (la leche o un golpe tuyo lo sacan). En un animal hace un nido: si muere pronto, salen larvas que atacan a tus enemigos. Mientras está fuera pierdes sus ventajas y su hambre se congela; vuelve solo, con lo que ha comido.

# Equipo de clase

Armadura propia de la clase. Con el conjunto completo ganas su efecto.

- **Cinchas de Anillas**: Tintineo de Guerra: el primer golpe tras 2 s corriendo empuja más.
- **Arnés del Rompehuesos**: Crujido: tus críticos ralentizan 1 s al objetivo (una vez cada 3 s por objetivo).
- **Muda del Dragón**: Rugido de Dragón: Furia Berserker suelta un rugido; los mobs no jefes a 8 bloques huyen y sufren el elemento de las escamas.
- **Furia del Wyrm**: Ira del Wyrm: con menos del 40 % de vida o en Furia Berserker te salen alas espectrales y cada crítico suelta un cono elemental de 4 bloques (una vez por segundo).
- **Galas del Saqueador**: Botín Dorado: al matar un mob hostil, 10 % de que suelte una pepita de oro que salta hacia ti.
- **Arnés de Hierro**: Pecho de Hierro: −5 % de daño de proyectiles.
- **Pieles de Bestia**: Olfato: los mobs hostiles a 12 bloques con menos del 30 % de vida brillan.
- **Placas de Ceniza**: Corazón de Brasas: cada golpe recibido acumula una brasa (máx. 5, 8 s). Embestida o Furia Berserker las liberan en un anillo de fuego de 4 bloques.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 1, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','bardo','Bardo',
':::caja Bardo
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/bard.png
Papel: Apoyo, Híbrido
Equipo inicial: Laúd, Espada de hierro, armadura de cuero
Subclases: Cantor de Guerra, Encantador, Juglar
:::
Mitad mago, mitad luchador, que combate tocando: mientras lleva un instrumento juega un minijuego de ritmo con clic izquierdo, clic derecho, Shift y espacio (cada carril sigue haciendo lo suyo). Acertar notas sube el combo, que da poder a la escuela musical, propia del Bardo. Sus conjuros van en partituras dentro del instrumento (mano secundaria) y se lanzan con el clic derecho: casi todos son auras para sus aliados.

Rasgo de clase: algo menos de vida máxima.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −35 % | Crece con tus puntos |
| Arco | −60 % | Crece con tus puntos |
| Armas pesadas | −50 % | Crece con tus puntos |
| Armas ligeras | −15 % | Crece con tus puntos |
| Armadura | −30 % | Crece con tus puntos |
| Escudos | −55 % | Crece con tus puntos |
| Pólvora | −60 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

Sin muro de Magia para: musical.

# Habilidades

- **Ritmo** (Nivel Total 1): Con un instrumento en la mano juegas un minijuego de ritmo: cada nota pide clic izquierdo, clic derecho, Shift o espacio, y la acción se hace de verdad. Solo es fallo no pulsar a tiempo el carril que pide la nota (pulsar otros no penaliza). Cada acierto sube el combo, da poder musical y acelera el tempo; un fallo te quita la mitad del combo. Las notas llegan en ráfagas con descansos entre ellas. Un clic izquierdo a compás hace más daño. Cada conjuro musical pide un combo mínimo al lanzarlo.
- **Armonía** (Nivel Total 5): Si tocas perfecto (todas las notas y ninguna pulsación de más), cada ciclo de ráfagas sube una etapa y tus auras son más fuertes. Un fallo o una pulsación de más baja dos etapas.
- **Contrapunto** (Nivel Total 15): Cada vez que el combo cruza 10, 20 o 30, todos tus conjuros en recarga pierden la mitad de lo que les queda.
- **Crescendo** (Nivel Total 30): Durante unos segundos el combo no baja con los fallos y cada acierto cuenta doble.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Compás

Aumenta el poder de la escuela musical.

- **Solista**: Más poder musical si no hay aliados cerca; algo menos si los hay.
- **Coro**: Más poder musical por cada aliado cercano (hasta 4); menos si tocas solo.

## Resonancia

Aumenta el radio de tus auras.

- **Eco Lejano**: Tus auras llegan mucho más lejos, pero sus efectos son algo más débiles.
- **Círculo Íntimo**: Tus auras abarcan menos, pero sus efectos son bastante más fuertes.

## Oído Absoluto

Ventana de acierto más amplia y, con más puntos, un fallo te quita menos combo (hasta solo un cuarto).

- **Tempo Presto**: Una pulsación de más por frase no rompe la Armonía, pero el tempo base es más rápido.
- **Tempo Largo**: Tempo más lento (también su subida por combo) y ventana de acierto aún mayor, a cambio de algo de poder musical.

## Reverberación

Los efectos de tus auras siguen unos segundos después de salir de ellas o de que termine la canción.

- **Estela**: Los efectos persisten más tiempo tras el aura, pero durante la persistencia son más débiles.
- **Última Nota**: Al terminar un aura suelta una onda que empuja y hace un poco de daño sónico a los enemigos cercanos.

## Danza

Tocar ya no te ralentiza, y corres más mientras suena una de tus canciones (cuenta para el tope de velocidad).

- **Paso Compartido**: Tus aliados dentro del aura reciben la mitad de tu bonus de velocidad de Danza; tú recibes algo menos.
- **Marcha Perfecta**: El bonus de velocidad de Danza es mayor, pero solo con la Armonía en marcha.

# Subclases

## Cantor de Guerra

![Cantor de Guerra](https://lubbock247.github.io/charcaland/img/mods/clases/sub-war_chanter.png)

Bardo de primera línea. Cada nota acertada suma daño con armas ligeras y pesadas (sobre tus muros), cada quinto golpe a compás suelta una onda sónica y, con la Armonía alta, golpeas aún más fuerte.

- **Furia Rítmica** (nivel de subclase 5): Con la Armonía en la etapa 3 o más, haces más daño cuerpo a cuerpo.

## Encantador

![Encantador](https://lubbock247.github.io/charcaland/img/mods/clases/sub-enchanter.png)

Maestro del control. Tus efectos de control duran más, el baile se contagia a los mobs cercanos y, desde el nivel 5, los mobs que salen del baile o de la Disonancia quedan hechizados y pelean entre ellos.

- **Hechizar** (nivel de subclase 5): Al terminar el Baile Forzado o la Disonancia, los mobs normales quedan hechizados unos segundos: no te atacan y pelean entre sí. Los jefes son inmunes.

## Juglar

![Juglar](https://lubbock247.github.io/charcaland/img/mods/clases/sub-minstrel.png)

El más versátil: más ranuras de partitura en tus instrumentos, conjuros con menos combo mínimo y, desde el nivel 5, el Recital: tras tres conjuros distintos seguidos, el siguiente es gratis y se recarga antes.

- **Recital** (nivel de subclase 5): Al lanzar tres conjuros distintos de tu instrumento en poco tiempo, el siguiente no cuesta maná y pierde tres cuartas partes de su recarga (con un tiempo mínimo entre usos).', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 2, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','clerigo','Clérigo',
':::caja Clérigo
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/cleric.png
Papel: Apoyo, Curación
Equipo inicial: Libro de conjuros de cobre (con Curar), armadura de cuero
Subclases: Ángel, Mártir, Intercesor
:::
Sanador sagrado: una especie de mago de curación que comparte la escuela sagrada con el Paladín. Su magia sagrada no tiene muro y el resto de escuelas pierde un 35 %. Es muy débil con armas, armaduras y escudos. Cura, alarga los buffs, purifica, protege con escudos de luz y salva del último golpe a sus aliados.

Rasgo de clase: algo más de vida máxima.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −35 % | Crece con tus puntos |
| Arco | −25 % | Crece con tus puntos |
| Armas pesadas | −50 % | Crece con tus puntos |
| Armas ligeras | −50 % | Crece con tus puntos |
| Armadura | −25 % | Crece con tus puntos |
| Escudos | −50 % | Crece con tus puntos |
| Pólvora | −75 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

Sin muro de Magia para: sagrada.

# Habilidades

- **Ojo del Sanador** (Nivel Total 5): Ves la vida de tus aliados cercanos sobre sus cabezas (también a través de las paredes). Los que bajan del 40 % brillan, y los tumbados por el Milagro muestran su cuenta atrás. Solo lo ves tú.
- **Imposición de Manos** (Nivel Total 5): Curas al aliado al que miras (cerca) un 30 % de su vida máxima, sin gastar maná. Escala con tu poder sagrado. Levanta a un aliado tumbado.
- **Santuario** (Nivel Total 15): Mantén la tecla: una esfera sagrada te rodea, empuja fuera a los enemigos y no deja pasar sus proyectiles (salvo los que tienen penetración). Bloquea el daño de área (explosiones, conjuros y nubes) a quien está dentro, que se lleva solo el escudo, y recibe los golpes de los enemigos que la tocan; se agrieta a medida que se debilita y acaba rompiéndose. Cuesta maná cada segundo; al soltar dura la mitad de lo que la mantuviste. Mientras la mantienes vas más lento y no lanzas conjuros.
- **Milagro** (Nivel Total 30): Si un aliado (también una mascota) iba a morir cerca de ti, queda tumbado unos segundos: no puede hacer nada ni recibir daño. Si otro jugador lo cura, se levanta; si no, muere. Cada aliado solo puede salvarse así cada cierto tiempo. No te salva a ti.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Sanación

Tus conjuros curan más y dan más absorción (también los que te lanzas a ti). No afecta a las habilidades de clase.

- **Canal de Vida**: Te curas mucho menos con tus conjuros, pero recuperas la mitad de lo que curas a otros (hasta 3 por lanzamiento).
- **Fe Propia**: Tus conjuros te curan mucho más a ti, pero mucho menos a los demás.

## Bendición

Los efectos beneficiosos que das con tus conjuros duran más. No afecta a las habilidades de clase.

- **Bendición Mayor**: Tus buffs suben un nivel (hasta III), pero cuestan más maná y duran algo menos.
- **Bendición Egoísta**: Tus buffs de área solo te afectan a ti, pero duran mucho más.

## Fervor

Más maná máximo, y regeneras más maná por cada aliado herido que tengas cerca (hasta 4). La fe se alimenta de la necesidad.

- **Retorno de Fe**: Menos maná máximo; al curar de verdad a otro recuperas parte del maná del conjuro.
- **Fe Ciega**: Regeneras mucho más maná fuera de combate y algo menos en combate.

## Purificación

Tus curas acortan los efectos negativos que tenga el curado.

- **Absolución**: La primera cura a cada aliado cada cierto tiempo le quita todos sus efectos negativos, pero la reducción de la rama es la mitad.
- **Penitencia**: Lo que acortas de un efecto negativo se lo pasas al enemigo más cercano, con la mitad de esa duración.

## Gracia Desbordante

Parte de la curación que sobra (la que pasa de la vida máxima) se convierte en absorción durante unos segundos.

- **Gracia Profunda**: Conviertes mucho menos sobrante en absorción, pero el tope sube a la mitad de la vida máxima.
- **Gracia Fugaz**: Conviertes más sobrante en absorción, pero el tope baja mucho.

# Subclases

## Ángel

![Ángel](https://lubbock247.github.io/charcaland/img/mods/clases/sub-angel.png)

Alas de luz: menos daño de caída y caída lenta, un halo que regenera a tus aliados cercanos y, desde el nivel 5, la Forma Angelical: vuelas unos segundos mientras tú y tus aliados regeneráis y os purificáis.

- **Forma Angelical** (nivel de subclase 5): Durante unos segundos vuelas (sin correr en el aire). Al activarla se purgan tus efectos negativos y los de tus aliados cercanos, y todos recibís Regeneración II y Absorción I mientras dura. Al terminar no sufres daño de caída.

## Mártir

![Mártir](https://lubbock247.github.io/charcaland/img/mods/clases/sub-martyr.png)

Cura con su propia sangre: más vida, menos daño recibido cuando está malherido y el Vínculo de Sangre, que le hace cargar con el dolor de un aliado y compartir el suyo con un enemigo. Desde el nivel 5, el Sacrificio: pagas vida para curar a un aliado, sin recarga. Si ya no puedes pagar, puedes dar tu vida por él.

- **Vínculo de Sangre** (nivel de subclase 1): Mira a un aliado o a un enemigo cercano y pulsa para unirte a él con un lazo de sangre (puedes tener uno de cada). Del daño que recibe tu aliado, la mitad te llega a ti como daño verdadero; tu enemigo sufre también una parte de todo el daño que recibes, incluida la vida que pagas con el Sacrificio. Se rompe si se alejan demasiado; pulsa mirando a un vinculado (o a nada) para romperlo.
- **Sacrificio** (nivel de subclase 5): Pagas parte de tu vida máxima y el aliado al que miras recupera parte de la suya (al menos lo que has pagado). Sin recarga. Si pagar te mataría, el icono se pone rojo: pulsa dos veces para dar tu vida: tu aliado recupera toda la vida que le falta, gana tantos corazones dorados como vida tenía y es invulnerable un instante. Su curación es verdadera: nada puede aumentarla ni reducirla.

## Intercesor

![Intercesor](https://lubbock247.github.io/charcaland/img/mods/clases/sub-intercessor.png)

Reza por un aliado aunque no lo vea: tu cuerpo se queda agachado y tú pasas a ser una cabeza flotante que lo acompaña. Desde ella lanzas tus conjuros, con menos poder cuanto más lejos esté tu cuerpo, y tu plegaria anula el primer golpe que iba a matarlo.

- **Plegaria** (nivel de subclase 1): Eliges a un aliado de la lista: tu cuerpo se queda agachado donde estás y tú apareces junto a tu aliado como una cabeza flotante que puede moverse a su alrededor (hasta 15 bloques). Tu aliado recibe Regeneración. Desde la cabeza lanzas tus conjuros, la Imposición de Manos y el Santuario, con menos poder cuanto más lejos esté tu cuerpo. Si golpean a tu cuerpo, el daño lo recibes tú; la cabeza no recibe daño. Vuelve a pulsar para cambiar de aliado o dejar de rezar.
- **Ángel Guardián** (nivel de subclase 5): Mientras rezas por un aliado, el primer golpe que iba a matarlo se anula. Cada aliado tiene su propia recarga. Se desbloquea en el nivel 5 de subclase.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 3, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','druida','Druida',
':::caja Druida
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/druid.png
Papel: Magia, Transformación
Equipo inicial: 4 libros de Estudio, Libro de conjuros de cobre (con Salpicadura Venenosa), armadura de cuero
Subclases: Círculo de la Luna, Forma Sobrenatural, Escultor
:::
Mago de la naturaleza que se transforma en las bestias que conoce. Estudia a las criaturas vivas con su libro y hace un ritual sobre sus restos para aprender su forma; cuando conoce bien una especie puede convertirse en ella, con su cuerpo, su vida y sus ataques. La escuela de naturaleza es suya: el resto de escuelas pierde un 35 % y es muy torpe con armas, armaduras y escudos.

Rasgo de clase: algo menos de vida máxima.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −35 % | Crece con tus puntos |
| Arco | −50 % | Crece con tus puntos |
| Armas pesadas | −60 % | Crece con tus puntos |
| Armas ligeras | −40 % | Crece con tus puntos |
| Armadura | −30 % | Crece con tus puntos |
| Escudos | −70 % | Crece con tus puntos |
| Pólvora | −75 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |

Sin muro de Magia para: de naturaleza.

# Habilidades

- **Forma Salvaje** (Desde el principio): Abre el bestiario y elige una especie que conozcas: tras unos segundos lanzando (recibir daño lo interrumpe) te conviertes en ella. Las formas van por rangos (I a IV): las de rango alto piden más nivel y más maná, y mientras mantienes la forma ese maná no se regenera. Tienes la vida, el tamaño, la velocidad y los ataques de la bestia, más fuertes cuanto más nivel tengas; tu inventario se guarda aparte hasta que vuelves (no recoges objetos ni abres contenedores), el clic derecho usa la habilidad de la bestia y no puedes lanzar conjuros, y tus rasgos de raza se suspenden. Si la bestia cae, vuelves a tu forma con la vida que tenías. Vuelve a pulsar (agachado, al instante) para volver a tu forma; la recarga empieza entonces. Al dormir, morir o desconectarte también vuelves.
- **Saber de las Bestias** (Desde el principio): Aprendes las formas de los animales y las bestias. Estudio: mantén clic derecho con un Libro de Estudio sobre una criatura viva hasta llenar la barra (si recibes daño, se reinicia; el libro se gasta al terminar). Ritual: lanza el conjuro Ritual del Druida (sin pergamino, está siempre en tu rueda) sobre los restos de una bestia recién muerta. Cada uno da un punto de conocimiento de su especie, y cada criatura solo se puede estudiar una vez y usar en un ritual una vez. Cada especie pide tantos puntos como su rango (de 1 a 4). Lo aprendido no se pierde al reiniciar la clase.
- **Rastrear Presas** (Nivel Total 5): Las bestias cercanas brillan durante unos segundos (solo para ti). Si fijas una especie en el bestiario, solo ves esa, y desde más lejos. Puedes usarla transformado.
- **Dominar Animal** (Nivel Total 15): El animal de una especie que conoces al que miras te obedece unos minutos como mascota: te sigue y ataca a tus enemigos (si sabe atacar). Puedes usarla transformado.
- **Enredaderas** (Nivel Total 30): Brotan enredaderas del suelo a tu alrededor durante un rato: tus aliados (y tú) se curan poco a poco dentro, y los enemigos que caminan sobre ellas van más lentos y se hieren al moverse, como en un arbusto de bayas. Tienes que salir de la forma para usarla.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Savia

Más poder en tus conjuros de la escuela de naturaleza.

- **Savia Venenosa**: Tus conjuros de naturaleza envenenan a lo que dañan, pero tu poder de naturaleza baja un poco.
- **Savia Vital**: Los conjuros de naturaleza que dañan te curan una parte del daño, pero tu poder de naturaleza baja un poco.

## Fiera

Tus formas de bestia tienen más vida y hacen más daño.

- **Cazador**: Tus formas hacen bastante más daño, pero tienen menos vida.
- **Coloso**: Tus formas tienen bastante más vida, pero hacen menos daño.

## Reserva Salvaje

Transformarte cuesta menos maná y tienes más maná máximo.

- **Forma Barata**: Transformarte cuesta mucho menos maná, pero cada forma dura como máximo unos minutos.
- **Forma Rica**: Transformarte cuesta más maná, pero tus formas son más fuertes en todo.

## Saber

Estudias antes, tienes más tiempo para el ritual y, con la rama llena, cada especie pide un punto de conocimiento menos.

- **Erudito**: Cada estudio da dos puntos de conocimiento, pero estudiar tarda más.
- **Carroñero**: Cada ritual da dos puntos de conocimiento, pero cuesta el doble de maná y tienes menos tiempo para hacerlo.

## Raíz

Regeneras vida mientras eres una bestia y te curas al volver a tu forma.

- **Savia Corporal**: Regeneras mucho más en forma de bestia, pero tus formas tienen algo menos de vida.
- **Salida Sanadora**: Al volver a tu forma te curas mucho más, pero ya no regeneras mientras eres una bestia.

# Subclases

## Círculo de la Luna

![Círculo de la Luna](https://lubbock247.github.io/charcaland/img/mods/clases/sub-moon_circle.png)

Druida del Círculo de la Luna: se transforma en un instante, casi sin recarga, y sus formas no le reservan maná. Al cambiar de una forma a otra conservas el mismo porcentaje de vida.

## Forma Sobrenatural

![Forma Sobrenatural](https://lubbock247.github.io/charcaland/img/mods/clases/sub-supernatural_form.png)

Bestia que hace magia: puede lanzar conjuros de naturaleza mientras está transformado, aunque sus formas son algo más débiles y esos conjuros cuestan más.

## Escultor

![Escultor](https://lubbock247.github.io/charcaland/img/mods/clases/sub-sculptor.png)

Rituales oscuros: arranca partes de los restos de las bestias (cabeza, torso, patas e instinto), las une en un Recipiente de Carne y, sobre un Altar de Carne, da vida a una quimera en la que puede transformarse. Cada creación le cuesta mucho maná y parte de su vida durante un rato.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 4, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','ingeniero','Ingeniero',
':::caja Ingeniero
Papel: Distancia, Munición
Equipo inicial: Pistola de chispa, 24 cartuchos de papel, armadura de cuero
Subclases: Pistolero, Artillero, Artificiero
:::
Armero de pólvora: dispara las armas de fuego de Create: Gunsmithing mejor que nadie y fabrica la munición de todo el servidor. Su recarga es un minijuego: acierta la zona perfecta para recargar al instante y pegar más fuerte, o encasquilla el arma. Pica fuerte, pero depende de una munición que cuesta fabricar, y es torpe con magia, arcos, escudos y armas pesadas.

Rasgo de clase, Armero: al fabricar munición a mano obtienes la mitad más.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −50 % | Crece con tus puntos |
| Arco | −50 % | Crece con tus puntos |
| Armas pesadas | −40 % | Crece con tus puntos |
| Armas ligeras | −20 % | Crece con tus puntos |
| Armadura | −20 % | Crece con tus puntos |
| Escudos | −50 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

# Habilidades

- **Recarga Activa** (Desde el principio): Al recargar un arma de fuego, un cursor recorre una barra. Vuelve a pulsar la tecla de recargar: en la zona perfecta recargas al instante y haces más daño unos segundos; en la zona buena recargas al instante; fuera de ellas el arma se encasquilla y la recarga va más lenta. Sin pulsar, la recarga es la normal.
- **Armero** (Desde el principio): Al fabricar munición de armas de fuego a mano obtienes la mitad más (las líneas automáticas de Create no cuentan).
- **Culatazo** (Nivel Total 5): Tu golpe cuerpo a cuerpo con un arma de fuego empuja al enemigo y lo aturde un instante (una vez cada pocos segundos).
- **Fuego Supresor** (Nivel Total 15): Durante unos segundos disparas más rápido y tus balas ralentizan.
- **Último Cargador** (Nivel Total 30): Durante unos segundos no gastas munición y todas tus recargas son perfectas.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Munición Improvisada

Probabilidad de que la primera bala tras recargar sea especial (incendiaria, aturdidora o congelante); en armas automáticas, las cinco primeras. Un icono junto a la mira te dice cuál será la siguiente.

- **Munición Oxidada**: Añade dos balas especiales: una envenena y otra marchita.
- **Munición Arcana**: Añade dos balas especiales: una hace levitar y otra teletransporta al objetivo hacia ti. Los jefes, en su lugar, se ralentizan.

## Recarga en Marcha

Vas más rápido mientras recargas, y una recarga perfecta te da un acelerón de unos segundos.

- **Huida Táctica**: Si recargas con un enemigo cerca, vas mucho más rápido mientras dura la recarga, pero el acelerón de la recarga perfecta es menor.
- **Impulso de Recarga**: Una recarga perfecta te lanza unos bloques hacia delante (una vez cada pocos segundos), pero las recargas que no son perfectas tardan algo más.

## Racha Perfecta

Cada recarga perfecta seguida suma daño, hasta seis veces. Se pierde al encasquillar o si pasas un rato sin disparar.

- **Racha Frágil**: Cada carga da más daño, pero recibir daño te quita dos cargas.
- **Racha Sostenida**: Encasquillar solo te quita dos cargas en vez de todas, pero cada carga da menos daño.

## Cartuchera

Las armas de fuego de tu barra rápida que no llevas en la mano se recargan solas, más despacio, con la munición de tu inventario.

- **Bandolera Giratoria**: Al vaciarse el arma cambias al instante a la siguiente arma cargada de tu barra, pero la cartuchera recarga más despacio.
- **Arma Arrojadiza**: Con el arma vacía, el clic izquierdo la lanza (daño de culata y aturdimiento); vuelve recargada a tu inventario a los pocos segundos. La cartuchera solo recarga las armas lanzadas.

## Mira Fija

Menos dispersión y más daño a los blancos lejanos.

- **Cazacabezas**: Los disparos a la cabeza hacen más daño, pero el resto de impactos hace menos.
- **Supresión**: Los impactos que no son en la cabeza ralentizan un instante, pero los disparos a la cabeza hacen menos daño.

# Subclases

## Pistolero

Duelista de armas ligeras (revólver, trabuco y escopeta): más cadencia, cambio de arma instantáneo y un enemigo retado contra el que pega más fuerte y que le hace menos daño.

- **Abanico** (nivel de subclase 5): Con el revólver, vacías el tambor en medio segundo golpeando el percutor: mucha más dispersión y algo menos de daño por bala. Después recargas.
- **Ojo Muerto** (nivel de subclase 10): Durante unos segundos marcas a los enemigos por los que pasas la mira. Al terminar, disparas una bala a la cabeza de cada marcado, gastando munición del cargador. Necesitas un arma ligera en la mano.

## Artillero

Fuego pesado (gatling, lanzacohetes, clavadora, lanzallamas y granadas): dispara más rápido cuanto más tiempo mantiene el gatillo, se mueve más rápido y aguanta mejor los empujones con las armas pesadas y bombardea zonas.

- **Bombardeo** (nivel de subclase 5): Marcas un punto lejano y, poco después, caen varios obuses a su alrededor (sin romper bloques ni dañar a tus aliados). Gasta un cohete pequeño o, si no tienes, algo de pólvora.
- **Modo Asedio** (nivel de subclase 10): Te anclas al suelo unos segundos: no puedes moverte, pero disparas mucho más rápido, sin gastar munición, haces más daño en área, recibes menos daño y nada te empuja.

## Artificiero

Torretas y artilugios: convierte el arma de su mano en una torreta, lanza minas invisibles y levanta trincheras de alambre. Las tres cosas gastan las mismas cargas.

- **Torreta** (nivel de subclase 1): Tecla de torreta: el arma de fuego de tu mano se coloca como torreta y dispara sola a tus enemigos con munición de tu inventario. Se rompe de un golpe y vuelve a tu inventario. Con la mano vacía recoges todas tus torretas y recuperas sus cargas.
- **Mina** (nivel de subclase 4): Tecla de mina: lanzas una mina que al segundo se vuelve invisible para tus enemigos y explota cuando la pisa uno. Puedes tener tres por carga; la más antigua desaparece. Se desbloquea en el nivel 4 de subclase.
- **Trinchera** (nivel de subclase 8): Tecla de trinchera: levantas un semicírculo de alambre de espino delante de ti. Frena como una telaraña y hiere a los enemigos que se mueven dentro; tú y tus aliados solo os frenáis un poco. Solo puede haber una. Se desbloquea en el nivel 8 de subclase.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 5, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','mago','Mago',
':::caja Mago
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/mage.png
Papel: Magia, Daño
Equipo inicial: Libro de conjuros de cobre (con Proyectil Mágico), armadura de cuero
Subclases: Cronomante, Elementalista, Mago de Batalla
:::
Lanzador de conjuros de Iron''s Spells. Mucho daño y utilidad a distancia a cambio de muy poca resistencia. Sus ramas aumentan el poder de hechizo, el maná y la velocidad de reutilización.

Rasgo de clase: menos vida máxima.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Arco | −25 % | Crece con tus puntos |
| Armas pesadas | −50 % | Crece con tus puntos |
| Armas ligeras | −50 % | Crece con tus puntos |
| Armadura | −25 % | Crece con tus puntos |
| Escudos | −50 % | Crece con tus puntos |
| Pólvora | −75 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

# Habilidades

- **Conjuro Gratuito I** (Nivel Total 5): Eliges un conjuro (selecciónalo en la rueda y usa /clase conjuro 1) que queda fijado para siempre en esta ranura. Mientras tengas cargas, lanzarlo gasta una carga en lugar de maná.
- **Sobrecarga** (Nivel Total 15): El siguiente conjuro que lances en unos segundos sale con 2 niveles más (aunque pase del máximo del conjuro), con su coste de maná. Después no regeneras maná durante unos segundos. Se desbloquea en el nivel 15.
- **Conjuro Gratuito II** (Nivel Total 30): Segunda ranura de conjuro gratuito (usa /clase conjuro 2), con 5 cargas y el límite de coste más alto. Se desbloquea en el nivel 30.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Poder

Aumenta el poder de todos tus hechizos. Con la rama llena, los conjuros que lanzas con el maná alto hacen más daño.

- **Poder a Distancia**: Más daño contra objetivos lejanos y menos contra los cercanos.
- **Poder a Quemarropa**: Más daño contra objetivos cercanos y menos contra los lejanos.

## Reserva

Aumenta tu maná máximo y la velocidad a la que lo recuperas (+40 % de maná por segundo con 10 puntos). Iron''s regenera según el maná máximo, así que el atributo de regeneración baja para compensar. Con la rama llena, al quedarte casi sin maná recuperas de golpe una parte (con cooldown).

- **Ráfaga de Maná**: Menos maná máximo, pero lo recuperas un 60 % más rápido (maná por segundo).
- **Pozo de Maná**: Mucho más maná máximo, pero lo recuperas un 40 % más despacio (maná por segundo).

## Cadencia

Reduce el tiempo de reutilización de tus hechizos. Con la rama llena, lanzar un conjuro de otra escuela que el anterior acorta la recarga de los demás.

- **Cadencia Arcana**: Aún menos tiempo de reutilización, a cambio de algo de poder de hechizo.
- **Magia de Sangre**: Si te falta maná, pagas el conjuro con vida, sin bajar de un mínimo.

## Convocación

Tus invocaciones tienen más vida y hacen más daño.

- **Legión**: Cada conjuro de invocar crea una invocación más, pero todas son más débiles.
- **Élite**: Cada conjuro de invocar crea una invocación menos (mínimo una), más fuertes y algo más caras.

## Fluidez

Te mueves más rápido; con la rama llena, lanzar conjuros no te ralentiza.

- **Paso Arcano**: Tras lanzar un conjuro corres más rápido un momento.
- **Caída de Pluma**: Sin daño por caída y caes despacio si mantienes saltar. Te mueves algo más lento.

# Subclases

## Cronomante

![Cronomante](https://lubbock247.github.io/charcaland/img/mods/clases/sub-chronomancer.png)

Mago del tiempo. Lanzas los conjuros más rápido (hasta un 20 % menos de tiempo de lanzamiento) y dominas dos habilidades: Retroceso Temporal, que te devuelve a donde estabas hace unos segundos recuperando vida y maná, y, desde el nivel 5 de subclase, Parada Temporal, una esfera que paraliza a enemigos y proyectiles durante un instante.

- **Retroceso Temporal** (nivel de subclase 1): Vuelves al sitio donde estabas hace unos segundos y recuperas parte de la vida y el maná que has perdido desde entonces (nunca te quita). Anula el daño de caída; con más nivel de subclase la ventana es más larga, recuperas más, se borran los efectos negativos recibidos en ese tiempo y tus conjuros lanzados en ella recuperan parte de su recarga. Si cambias de dimensión, mueres o te teletransportas lejos, el historial se borra.
- **Parada Temporal** (nivel de subclase 5): Creas una esfera de tiempo detenido a tu alrededor. Todo lo que hay dentro, y lo que entre mientras dura (proyectiles incluidos), queda paralizado: tú y tus aliados no. Los jefes solo quedan paralizados una parte del tiempo. La esfera se ve gris desde dentro y desde fuera; los jugadores paralizados ven todo en gris, pasan a tercera persona y oyen un tictac hasta que termina. Gasta maná. Se desbloquea en el nivel 5 de subclase.

## Elementalista

![Elementalista](https://lubbock247.github.io/charcaland/img/mods/clases/sub-elementalist.png)

Tus conjuros acumulan cargas en los enemigos; al llenarse detonan según la escuela: fuego explota, hielo congela, rayo salta en arcos, sangre roba vida, ender teletransporta, evocación alza colmillos, naturaleza enraíza y envenena, eldritch deja la Marca del Vacío (guarda el daño que recibe y luego implosiona), y agua (con T.O Magic ''n Extras) lanza una ola que empuja y moja.

## Mago de Batalla

![Mago de Batalla](https://lubbock247.github.io/charcaland/img/mods/clases/sub-battle_mage.png)

Mago de primera línea que alterna espada y hechizo. Cada conjuro imbuye tu arma con su escuela (fuego quema, hielo ralentiza, rayo salta, sangre cura, naturaleza envenena, ender te lleva a su espalda, evocación alza colmillos, eldritch suelta una onda sónica en línea y agua empuja); cada 3 golpes seguidos tu siguiente conjuro cuesta menos maná. No te interrumpen al lanzar, pierdes los muros de armas cuerpo a cuerpo y el maná que gastas te da un escudo.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 6, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','monje','Monje',
':::caja Monje
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/monk.png
Papel: Cuerpo a cuerpo, Movilidad
Equipo inicial: Nada
Subclases: Danza Aérea, Palma Pesada, Fusión Elemental
:::
Luchador desarmado y sin armadura. Su nivel le da una base de daño y defensa; el resto lo gana en combate acumulando cargas de Fuego, Piedra o Agua. Llevar armadura apaga sus pasivas y borra las cargas, salvo las vestiduras de monje (su equipo de clase). Nunchaku, sai, bo y nudilleras cuentan como desarmado.

Cuerpo Marcial: sin armadura (las vestiduras de monje no cuentan), daño desarmado, armadura y dureza que crecen con tus puntos de clase base (completos con 30). Fuego resta un 25 % a esta armadura y Agua un 25 % a este daño.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −70 % | Crece con tus puntos |
| Arco | −30 % | Crece con tus puntos |
| Armas pesadas | −35 % | Crece con tus puntos |
| Armas ligeras | −40 % | Crece con tus puntos |
| Escudos | −100 % | Crece con tus puntos |
| Pólvora | −60 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

# Habilidades

- **Posturas Elementales** (Nivel Total 5): Cada pulsación pasa a la siguiente postura (Agua, Piedra, Fuego). Solo acumulas cargas de la postura activa: Fuego con cada golpe desarmado (más daño), Piedra al recibir golpes (más armadura) y Agua al correr, esquivar o desviar (más velocidad y salto). Al llegar al máximo, o con Shift + golpe (o agachado + esta tecla) desde 10 cargas, tu siguiente golpe desarmado gasta todas: Golpe Ígneo, aturdimiento o Contracorriente. Al cambiar de postura descargas las de la anterior en un efecto de área. Las cargas se pierden poco a poco si dejas de ganarlas y al ponerte armadura.
- **Desvío de Proyectiles** (Nivel Total 15): Automático, con tiempo de recarga. Reduces el daño de un proyectil en un valor igual a tu Nivel Total. Si lo dejas en cero, lo devuelves. Da cargas: +1 en Fuego, +3 en Agua y +1 en Piedra.
- **Paso Ligero** (Nivel Total 30): No recibes daño por caída y caminas sobre el agua. En Postura de Fuego también caminas sobre la lava.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Llama

Potencia las cargas de Fuego: más daño por carga y una onda de descarga más fuerte.

- **Llama Constante**: Las cargas de Fuego se pierden la mitad de rápido, pero cada una da un 20 % menos de daño.
- **Ignición Temprana**: Puedes lanzar el Golpe Ígneo desde 6 cargas, pero hace +4 % de daño por carga en vez de +5 %.

## Marea

Potencia las cargas de Agua: más velocidad y salto por carga y una descarga más fuerte.

- **Impulso de Carrera**: Tras correr un momento, tu siguiente golpe desarmado hace más daño y empuja más.
- **Pies Ligeros**: Ignoras telarañas, arena de almas, miel, nieve en polvo y la ralentización al comer o usar objetos. Algo menos de velocidad.

## Roca

Potencia las cargas de Piedra: más armadura y dureza por carga y más absorción al descargar.

- **Piel Espiritual**: Menos armadura y dureza, pero recibes mucho menos daño mágico y elemental.
- **Eco de Piedra**: La absorción de la descarga de Piedra se duplica, pero solo ganas cargas de Piedra con golpes de 4 o más de daño.

## Maestría de Postura

Tus descargas al cambiar de postura y tus efectos propios son más fuertes: +20 % con 5 puntos y +40 % con 10 (las cargas máximas siguen siendo 10).

- **Postura Dominante**: Agachado + tecla de posturas fija tu postura favorita: su descarga y su efecto propio son un 30 % más fuertes, y los de las otras dos, un 30 % más débiles.
- **Flujo Continuo**: Al cambiar de postura conservas el 30 % de las cargas en la nueva y descargas solo el resto. Cambias de postura 1 s más despacio.

## Meditación

Agachado y quieto unos segundos, te curas poco a poco hasta un límite de vida. Recibir daño la interrumpe. Al dejar de meditar ganas 4 cargas de tu postura que no se pierden durante 10 s.

- **Trance Profundo**: Te curas el doble de rápido meditando y hasta el 80 % de tu vida, pero tardas más en empezar.
- **Mente Clara**: Al meditar purgas un efecto negativo cada 5 s.

# Subclases

## Danza Aérea

![Danza Aérea](https://lubbock247.github.io/charcaland/img/mods/clases/sub-breeze_master.png)

Pelea en el aire. En postura de Agua sus golpes levantan al enemigo; en el aire cada golpe le deja flotando un momento y pega cada vez más fuerte, y agachado estrella al enemigo contra el suelo con daño según la altura. Conserva el Impulso de Viento. En el suelo pega algo menos.

- **Impulso de Viento** (nivel de subclase 1): Un impulso horizontal en el aire, con cargas que se recuperan solas.

## Palma Pesada

![Palma Pesada](https://lubbock247.github.io/charcaland/img/mods/clases/sub-heavy_palm.png)

Golpes que empujan y llegan más lejos. Agachado cargas la palma (más daño y empuje; a carga completa rompe la guardia). Si el enemigo lanzado choca contra un bloque u otro enemigo, recibe daño extra y queda aturdido e inhabilitado.

## Fusión Elemental

![Fusión Elemental](https://lubbock247.github.io/charcaland/img/mods/clases/sub-triworld_guardian.png)

Mezcla dos posturas: al cambiar, la anterior se queda de secundaria con la mitad de sus cargas y se descarga cuando la sustituye otra. Mientras las dos tienen cargas, sus golpes combinan los elementos: Vapor (Fuego y Agua) ciega y quema, Magma (Fuego y Piedra) deja un rastro ardiente y quita armadura, y Barro (Agua y Piedra) enraíza y frena. Tiene menos cargas máximas y se le pierden más rápido.

# Equipo de clase

Armadura propia de la clase. Con el conjunto completo ganas su efecto.

- **Gi Anillado**: Anillas Sonoras: cada carga suena y, al llegar al umbral, las anillas suenan en acorde.
- **Hábito de Cristal**: Reflejo de Cristal: el Desvío de Proyectiles da +1 carga con un destello prismático.
- **Manto Escamado**: Danza del Dragón: al disparar un efecto propio, un dragón espectral del color de la postura te rodea 4 s y muerde al enemigo más cercano cada segundo.
- **Vestiduras del Wyrm**: Puño del Wyrm: cada efecto propio lanza una cabeza de dragón de energía que recorre 8 bloques en línea. Fuego: caminar sobre lava en Postura del Fuego da velocidad. Hielo: en Agua congelas el agua al caminar. Rayo: en Piedra, los golpes fuertes que recibes sueltan una chispa.
- **Túnica del Peregrino**: Peregrinaje: la Meditación cura un 20 % más.
- **Gi de Hierro**: Postura Firme: Piedra gana carga con golpes desde 1,5 HP.
- **Vendas del Novicio**: Primer Paso: al entrar en una postura sin cargas recibes 1, y las cargas decaen un 10 % más despacio.
- **Kesa de Obsidiana**: Sello de Postura: las cargas de Piedra decaen la mitad de rápido y, al cambiar de postura con 5 cargas o más, dejas un sello rúnico que repite la descarga al 30 % a los 3 s.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 7, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','paladin','Paladín',
':::caja Paladín
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/paladin.png
Papel: Tanque, Apoyo
Equipo inicial: Espada de piedra, armadura de malla
Subclases: Protector, Cruzado, Juggernaut de Carga
:::
El tanque del grupo. Aguanta más que nadie con armadura y escudo, atrae a los enemigos y protege a sus aliados. Hace poco daño por sí solo.

Rasgo de clase: más vida máxima.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −75 % | Crece con tus puntos |
| Arco | −75 % | Crece con tus puntos |
| Pólvora | −60 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

Sin muro de Magia para: sagrada.

# Habilidades

- **Castigo Divino** (Nivel Total 1): Cada pocos golpes cuerpo a cuerpo, tu arma descarga un castigo sagrado que añade daño al golpe; contra no-muertos y criaturas del Nether, el doble.
- **Provocación** (Nivel Total 10): Obliga a los mobs cercanos a atacarte, los ralentiza y reduce durante unos segundos el daño que recibes.
- **Guardia Firme** (Nivel Total 10): Haces más daño a los enemigos que te tienen como objetivo.
- **Baluarte** (Nivel Total 30): Durante unos segundos reduces gran parte de todo el daño que recibes.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Coraza

Multiplica la armadura y la dureza que te dan las piezas que llevas puestas.

- **Coraza Pesada**: Tus piezas de armadura protegen aún más, pero vas algo más lento.
- **Cuerpo Colosal**: Más vida máxima, pero vas algo más lento.

## Voluntad

Los efectos negativos te duran menos.

- **Voluntad contra el Daño**: Inmune a los efectos que hacen daño (veneno, wither, quemaduras). Los demás efectos negativos te duran más.
- **Voluntad contra el Control**: Inmune a lentitud, debilidad, ceguera, fatiga, náusea y oscuridad. Los demás efectos negativos te duran más.

## Empuje

Te empujan menos y tú empujas más a los enemigos.

- **Contragolpe de Escudo**: Al bloquear con escudo un golpe cuerpo a cuerpo, despides al atacante.
- **Onda de Choque**: Cada Castigo Divino suelta además una onda que empuja a los enemigos que tienes cerca.

## Estandarte

Aura a tu alrededor: tú y tus aliados ganáis armadura y los efectos negativos os duran menos. No se suma a la de otro Paladín.

- **Estandarte de Guerra**: Tu aura también aumenta el daño de tus aliados, pero tú pierdes armadura.
- **Estandarte de Vida**: Parte del daño que reciben tus aliados dentro del aura (no tú) se les devuelve como curación unos segundos después, si siguen vivos.

## Castigo

Más daño contra no-muertos y mobs del Nether, y algo más de daño general si no llevas escudo.

- **Juicio**: Tu Castigo Divino también golpea en área: los enemigos cerca del objetivo reciben parte de su daño sagrado.
- **Juramento**: Tu golpe marca al objetivo unos segundos (uno a la vez). Si ataca a uno de tus aliados en vez de a ti, recibe daño sagrado según lo que ha hecho y se frena.

# Subclases

## Protector

![Protector](https://lubbock247.github.io/charcaland/img/mods/clases/sub-blessed_guardian.png)

Protector: el tanque que recibe el daño de los demás. Tu Égida Sagrada te da corazones dorados que se rellenan tras unos segundos sin recibir daño, así que también te sirve en solitario. Con Custodia proteges a un aliado (dos desde el nivel 10): parte del daño que recibe te llega a ti y lo reduce tu armadura. Desde el nivel 5, tu Baluarte protege también a tus custodiados y saltas a su lado. Haces menos daño.

- **Custodia** (nivel de subclase 1): Mira a un aliado y pulsa para custodiarlo: mientras esté cerca, parte del daño que recibe te llega a ti, y lo reducen tu armadura y tus defensas (tu Égida Sagrada lo absorbe primero). Desde el nivel 10 de subclase puedes custodiar a dos. Pulsa mirando a un custodiado para soltarlo, o mirando a nada para soltarlos a todos.
- **Baluarte Compartido** (nivel de subclase 5, sustituye a Baluarte): Al activar Baluarte, tus custodiados cercanos también quedan protegidos por él, y saltas junto al que esté más lejos.

## Cruzado

![Cruzado](https://lubbock247.github.io/charcaland/img/mods/clases/sub-unyielding_bastion.png)

Cruzado: el tanque que pega con la luz. Tu armadura te da poder sagrado (Fe Armada) y te sigue un Aura de Cruzada que quema a los enemigos cercanos, con más fuerza contra no-muertos y mobs del Nether. Con Comunión, los conjuros sagrados de mejora y curación que te lanzas también llegan, más débiles, a los aliados de tu aura. Desde el nivel 5, tu Baluarte agranda el aura y hace gratis los conjuros sagrados. Pegas menos con las armas.

- **Baluarte Radiante** (nivel de subclase 5, sustituye a Baluarte): Mientras dura Baluarte, tu Aura de Cruzada crece y hace más daño, y tus conjuros sagrados no cuestan maná.

## Juggernaut de Carga

![Juggernaut de Carga](https://lubbock247.github.io/charcaland/img/mods/clases/sub-charging_juggernaut.png)

Una montaña de vida que gana Impulso al moverse en cualquier dirección (y lo guarda un momento al pararse): su siguiente golpe pega más fuerte. Al activar el Baluarte hace una carga corta que arrastra a los enemigos y los estampa contra las paredes, y después aguanta con el Baluarte normal. Salta menos y nada peor.

- **Baluarte de Embestida** (nivel de subclase 5, sustituye a Baluarte): Al activar Baluarte cargas unos bloques hacia donde miras, dejando una estela de viento, y arrastras delante del escudo a quien arrolles; si lo estampas contra una pared, queda aturdido y recibe daño según tu vida máxima. Los jefes no se arrastran: reciben ese golpe y salen empujados. Atraviesas bloques débiles (hojas, cristal, puertas, vallas y trampillas de madera...) rompiéndolos, pero cada uno te hace algo de daño según su dureza. Después, Baluarte sigue como siempre y controlas tú el movimiento.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 8, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','ranger','Ranger',
':::caja Ranger
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/ranger.png
Papel: Distancia, Daño
Equipo inicial: Arco, 64 flechas, armadura de cuero
Subclases: Maestro de Bestias, Flecha Garfio, Francotirador
:::
Tirador con arco. Daño constante a distancia, flechas rápidas y de largo alcance, y buena movilidad. Puede llevar armadura sin penalización.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −40 % | Crece con tus puntos |
| Armas pesadas | −45 % | Crece con tus puntos |
| Armas ligeras | −35 % | Crece con tus puntos |
| Escudos | −30 % | Crece con tus puntos |
| Pólvora | −40 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

# Habilidades

- **Conservación de Munición** (Nivel Total 5): Cada disparo con arco o ballesta tiene una probabilidad de no gastar munición.
- **Volea** (Nivel Total 10): Durante unos segundos, tu siguiente disparo con arco o ballesta sale en abanico de 5 flechas con menos daño cada una. Gasta 3 flechas (con menos, salen menos) y las de más no se pueden recoger. Se desbloquea en el nivel 10.
- **Doble Salto** (Nivel Total 15): Pulsa saltar otra vez en el aire para dar un segundo salto.
- **Disparo Pesado** (Nivel Total 30): Mantener el arco tensado al máximo aumenta el daño del disparo por tramos de tiempo.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Puntería

Más daño con arcos y ballestas, y zoom al agacharte con el arco en la mano o al tensarlo. Con la rama llena, tus flechas en la cabeza hacen más daño.

- **Tirador Firme**: Más daño si llevas un momento sin moverte; menos si disparas corriendo o en el aire.
- **Tirador Móvil**: Más daño mientras te mueves; menos si estás quieto.

## Tensión

Tensas el arco más rápido. Con la rama llena, al matar, la siguiente flecha que tenses en unos segundos sale tensada al máximo al instante.

- **Tirador Ágil**: Tensar el arco no te ralentiza, pero tensas algo más despacio.
- **Contraataque Veloz**: Tras recibir un golpe cuerpo a cuerpo, tu siguiente flecha sale con carga instantánea y algo menos de daño.

## Alcance

Tus proyectiles vuelan más rápido y llegan más lejos. No aumenta el daño. Con la rama llena, tus flechas no caen durante los primeros bloques de vuelo.

- **Perforante**: La flecha atraviesa a un enemigo más, con algo menos de daño al primero.
- **Marca de Cazador**: El impacto marca al objetivo: recibe más daño de todas las fuentes.

## Flechas Especiales

Los efectos de tus flechas con poción duran más y son más fuertes.

- **Flecha Explosiva**: Las flechas normales explotan al impactar sin romper bloques y empujan a los enemigos cercanos, con menos daño directo.
- **Flecha Pegajosa**: El impacto ralentiza al objetivo, pero tus flechas vuelan algo más despacio.

## Retirada

Con la rama llena, tras recibir un golpe cuerpo a cuerpo corres más rápido unos segundos.

- **Salto Evasivo**: Cada cierto tiempo, el primer golpe cuerpo a cuerpo te hace saltar hacia atrás sin recibir daño.
- **Trampa de Cazador**: Tras recibir un golpe cuerpo a cuerpo dejas una trampa que ralentiza mucho a quien la pise.

# Subclases

## Maestro de Bestias

![Maestro de Bestias](https://lubbock247.github.io/charcaland/img/mods/clases/sub-beast_master.png)

Tus mascotas vinculadas son más fuertes, rápidas y resistentes, y se salvan de la muerte volviendo a tu punto de aparición, donde pierden sus efectos de poción no permanentes, se apagan si ardían y son invulnerables 5 s. Los vínculos se hacen y se rompen solo con el Libro de Vínculos.

## Flecha Garfio

![Flecha Garfio](https://lubbock247.github.io/charcaland/img/mods/clases/sub-agile_scout.png)

Arquero de cuerda: sus flechas de cuerda (un tirón cada pocos segundos) le llevan hasta donde se clavan o traen hacia él a los enemigos pequeños; a los jugadores, con menos fuerza, y nada si se cubren con el escudo. Tensar el arco en el aire le deja suspendido un momento y ese disparo pega más; en el suelo tensa algo más despacio. Conserva la velocidad y el triple salto.

- **Triple Salto** (nivel de subclase 1, sustituye a Doble Salto): Añade un tercer salto en el aire.

## Francotirador

![Francotirador](https://lubbock247.github.io/charcaland/img/mods/clases/sub-sniper.png)

Flechas rapidísimas y mucho más daño por disparo, a cambio de tensar el arco más despacio. Te escondes agachado y quieto (los mobs lejanos te pierden y tu primer disparo pega más), y marcas a tu presa con el catalejo para un disparo devastador.

- **Disparo Letal** (nivel de subclase 1, sustituye a Disparo Pesado): Mejora Disparo Pesado: los tramos llegan antes y el último es mucho más fuerte.
- **Marca de Mira** (nivel de subclase 4): Mira a un enemigo con un catalejo unos segundos seguidos para marcarlo (solo uno a la vez). Brilla para ti y tu siguiente disparo que lo alcance hace mucho más daño. Se desbloquea en el nivel 4 de subclase.
- **Escondite** (nivel de subclase 7): Agachado y quieto unos segundos, te escondes: los mobs lejanos no te detectan y dejan de perseguirte, y los demás jugadores no ven tu nombre. Tu primer disparo desde el escondite hace más daño. Moverte, levantarte o disparar lo rompe. No te vuelve invisible. Se desbloquea en el nivel 7 de subclase.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 9, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','picaro','Pícaro',
':::caja Pícaro
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/rogue.png
Papel: Cuerpo a cuerpo, Sigilo
Equipo inicial: Espada de hierro, armadura de cuero
Subclases: Cambiarrostros, Ilusionista de Sombras, Hoja Arcana
:::
Asesino ágil con armas ligeras. Se vuelve invisible, golpea por sorpresa con críticos seguros y se mueve muy rápido. Muy frágil si lo atrapan.

Rasgo de clase: menos vida máxima.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −45 % | Crece con tus puntos |
| Arco | −35 % | Crece con tus puntos |
| Armas pesadas | −55 % | Crece con tus puntos |
| Armadura | −40 % | Crece con tus puntos |
| Escudos | −70 % | Crece con tus puntos |
| Pólvora | −50 % | Crece con tus puntos |
| Esferas | −100 % | Fijo desde el principio |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

# Habilidades

- **Sigilo** (Desde el principio): Al agacharte te vuelves invisible de verdad mientras te quede barra de Sigilo. Atacar o lanzar un hechizo gasta buena parte de la barra.
- **Sombra Persistente** (Nivel Total 5): Si dejas el Sigilo justo después de atacar desde él (o se te acaba la barra al hacerlo), sigues invisible un momento para todos menos para el golpeado: tu siguiente golpe a otro objetivo cuenta como desde el Sigilo. Se desbloquea en el nivel 5.
- **Desvanecerse** (Nivel Total 15): Entras en Sigilo al instante y unos segundos sin gastar barra, aunque esté vacía. Los mobs que te perseguían te pierden y quedan desorientados (Lentitud). Con el Doble de Sombras, también sale tu doble. Se desbloquea en el nivel 15.
- **Golpe de Gracia** (Nivel Total 30): Tu siguiente golpe cuerpo a cuerpo en unos segundos suma una parte de la vida que le falta al objetivo (menos contra jefes, con un máximo). Se desbloquea en el nivel 30.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Sombra

Los mobs te detectan desde más cerca, y tus críticos desde invisibilidad hacen más daño.

- **Golpe a Traición**: Más daño contra enemigos que no te tienen como objetivo. El sigilo te dura menos.
- **Sigilo Profundo**: El sigilo te dura bastante más, pero los mobs te detectan desde más lejos.

## Filo

Atacas más rápido y tus críticos hacen más daño. Con la rama llena, matar con un crítico te devuelve parte de la barra de Sigilo.

- **Ráfaga**: Atacas aún más rápido, con algo menos de daño.
- **Estocada**: Ignoras parte de la armadura del objetivo, pero atacas más despacio.

## Viento

Te mueves más rápido. Con la rama llena, tus pasos, caídas y chapoteos no hacen vibraciones: no activas sensores de sculk ni despiertas al Guardián.

- **Esquiva**: Probabilidad de esquivar golpes y proyectiles saltando hacia atrás. Menos vida máxima.
- **Ligereza**: Más velocidad de movimiento y de ataque, pero el sigilo se agota antes.

## Toxinas

Tus golpes pueden envenenar con Toxina, un daño lento que no se acumula.

- **Dosis Concentrada**: La Toxina hace el mismo daño, pero mucho más rápido.
- **Dosis Prolongada**: La Toxina hace el mismo daño, más despacio, y ralentiza mientras dura.

## Acrobacia

La esquiva de Epic Fight gasta menos estamina y su invulnerabilidad dura más.

- **Contraataque**: Tras esquivar con éxito, tu siguiente golpe hace más daño.
- **Voltereta Larga**: La esquiva recorre más distancia, pero su invulnerabilidad dura menos.

# Subclases

## Cambiarrostros

![Cambiarrostros](https://lubbock247.github.io/charcaland/img/mods/clases/sub-face_changer.png)

Espía y suplantador. Con un catalejo estudias a jugadores y a mobs humanoides hasta aprender su rostro, y luego te disfrazas de ellos: con un rostro de mob su facción te ignora, y con el de un jugador los demás te confunden con él.

- **Catalejo de Espía** (nivel de subclase 1): Al mirar con un catalejo ves la vida del objetivo y, con más nivel de subclase, su armadura y sus efectos; además queda marcado y brilla solo para ti unos segundos. Mirar a un jugador o a un aldeano, illager, bruja, piglin o no-muerto humanoide acumula estudio (no hace falta que sea seguido): al completarlo aprendes su rostro. Los mobs se aprenden por tipo y los jugadores uno a uno. A alguien disfrazado no se le puede estudiar.
- **Disfraz** (nivel de subclase 1): Abre la lista de rostros aprendidos y te pones uno. Con el de un mob, toda su facción te ignora. Con el de un jugador, los demás ven su skin, su tamaño y su nombre, desapareces del Tab y en los mensajes de muerte sale su nombre. Tus aliados te ven disfrazado, pero con tu nombre real. Atacar no lo rompe, pero te delata ante el golpeado y los de su facción cercanos; los mobs que ya te perseguían saben que eres un impostor hasta que pierden el agro. El agua, la lluvia, el fuego o entrar en sigilo rompen el disfraz y te dan una breve huida (Velocidad e invisibilidad). Vuelve a pulsar para quitártelo; la recarga empieza cuando termina el disfraz. Es solo visual: tu hitbox y tu alcance no cambian.

## Ilusionista de Sombras

![Ilusionista de Sombras](https://lubbock247.github.io/charcaland/img/mods/clases/sub-shadow_illusionist.png)

Maestro del engaño: aún más difícil de detectar, y al volverte invisible deja un doble suyo que corre, ataca al aire y se lleva a los enemigos. Puede cambiarse de sitio con él, y su primer golpe a cada perseguidor es un crítico por la espalda. Si se lo rompen, pierde buena parte de su Sigilo.

- **Doble de Sombras** (nivel de subclase 1): Al hacerte invisible aparece tu doble, con tu nombre y tu equipo: sigue corriendo hacia donde ibas, repite tu último ataque y los mobs que iban a por ti van a por él. Dura unos segundos o hasta que lo rompan; al romperse ciega a los enemigos cercanos y pierdes parte de tu barra de Sigilo. Agachado, golpea al aire para cambiar el sitio con él (una vez por doble). Tu primer golpe a cada enemigo que persigue a tu doble es un crítico por la espalda.

## Hoja Arcana

![Hoja Arcana](https://lubbock247.github.io/charcaland/img/mods/clases/sub-arcane_blade.png)

Pícaro que también lanza hechizos: pierde el muro de Magia y gana maná y poder. Con un arma ligera en la mano, sus conjuros ofensivos se guardan en la hoja y se descargan sobre el enemigo al apuñalarlo (los de apoyo y los continuos se lanzan normal), con más poder (aún más desde invisibilidad). Mientras lleva un conjuro guardado pierde maná, y si le golpean le estalla encima.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 10, NULL);

INSERT INTO paginas (seccion, categoria, slug, titulo, contenido, padre_id, orden, icono) VALUES
('mods','','maestro-del-giro','Maestro del Giro',
':::caja Maestro del Giro
Imagen: https://lubbock247.github.io/charcaland/img/mods/clases/spin_master.png
Papel: Escaramuzador, Híbrido
Equipo inicial: Bandolera de Esferas, 3 bolas de hierro, armadura de cuero
Subclases: Energía del Caballo, Visión de Escaneo, Trampero de Giro
:::
*Clase experimental en esta versión del mod.*

Lanza bolas de distintos materiales que se clavan girando, rebotan y vuelven a la mano: clic izquierdo, guiada hacia donde apuntas; clic derecho, curva y se puede cargar; la bandolera guarda las bolas y una tecla cambia la que usas. Escaramuzador híbrido: golpea de cerca y de lejos y premia el ritmo, el combo y la precisión. Cada impacto encadenado sube su Giro, que potencia las bolas y carga el Rectángulo Dorado.

Rasgo de clase: algo menos de vida máxima.

# Muros

| Disciplina | Penalización | Cómo se aplica |
|---|---|---|
| Magia | −50 % | Crece con tus puntos |
| Arco | −40 % | Crece con tus puntos |
| Armas pesadas | −50 % | Crece con tus puntos |
| Armas ligeras | −20 % | Crece con tus puntos |
| Armadura | −30 % | Crece con tus puntos |
| Escudos | −60 % | Crece con tus puntos |
| Pólvora | −60 % | Crece con tus puntos |
| Magia sagrada | −100 % | Fijo desde el principio |
| Magia musical | −100 % | Fijo desde el principio |
| Magia de naturaleza | −100 % | Fijo desde el principio |

# Habilidades

- **Lanzamiento de Esferas** (Nivel Total 1): Con la bandolera en la mano: clic izquierdo, la bola va guiada hacia donde apuntas (llega más lejos, pero algo más lenta); clic derecho, curva hacia donde miras, y si lo mantienes se carga (mientras cargas vas más lento): la bola cargada es un rompeguardias, ignora parte de la armadura según la carga y llega algo más lejos; con la carga completa desactiva el escudo del objetivo y le deja la Guardia Rota (menos armadura) unos segundos. Si la sigues manteniendo hasta sobrecargarla, al impactar el giro mueve los músculos del objetivo: usa a la fuerza lo que lleva en la mano (ataca con el arma o los puños, tensa el arco hasta disparar, carga la ballesta, se come la comida, lanza el conjuro de su bastón) y no puede parar hasta terminar. Los jefes no se ven afectados. La bola se clava y gira 1 segundo en el objetivo, dañándolo con varios ticks (se salta su invulnerabilidad); cada tick pierde contra la armadura lo mismo que perdería el impacto entero de un solo golpe. Cada rebote, en un bloque o al terminar de girar en un enemigo, la manda hacia donde mira tu cámara: el siguiente enemigo lo apuntas tú. Sin rebotes, vuelve a la mano. Pulsar justo cuando llega es una Captura Perfecta: más Giro y la relanzas al instante. Cada bloque rebotado antes del impacto le suma daño.
- **Giro** (Nivel Total 1): Barra de 0 a 100 % que sube con cada impacto, más si los encadenas. Si una bola vuelve sin impactar a ningún enemigo, pierdes la mitad; fuera de combate baja poco a poco. Con el 33 %: un rebote más y estelas doradas. Con el 66 %: el efecto del material es más fuerte y algo más de daño. Con el 100 %: puedes usar el Rectángulo Dorado (desde el Nivel Total 30).
- **Ruta de Rebotes** (Nivel Total 5): Tiro de billar: tu bola sale disparada hacia el enemigo al que apuntas y salta de enemigo en enemigo, golpeando a cada uno de pasada (cada golpe pega más que el anterior), hasta clavarse en el último. Con un solo enemigo, rebota a su alrededor y vuelve a por él. Cada golpe sube tu Giro.
- **Giro Reverso** (Nivel Total 15): Tira de tu bola clavada (o del último enemigo que golpeaste hace muy poco) y lo arrastra hacia ti. Los jefes no se mueven. Detona tus minas.
- **Paso de Giro** (Nivel Total 15): Impulso en espiral de unos 6 bloques hacia donde te mueves (o hacia donde miras si estás quieto). Tu siguiente impacto poco después da más Giro.
- **Rectángulo Dorado** (Nivel Total 30): Con el Giro al 100 %, una secuencia automática con cámara de cine: el tiempo se detiene a tu alrededor, escaneas al enemigo al que apuntas y le lanzas una bola dorada que lo retiene en una rotación infinita, dañándolo sin parar; aunque intente escapar, la rotación lo arrastra de vuelta. Un último golpe crítico lo hunde contra el suelo y la rotación salta a los enemigos cercanos. Mientras dura no puedes moverte, pero no recibes daño.

# Ramas

Cada rama tiene 10 niveles y cada nivel cuesta 1 punto de clase. Al llenar una rama eliges uno de sus dos perks.

## Rotación

Tus bolas hacen más ticks de daño mientras giran clavadas (en los golpes únicos, más daño) y tu Giro sube más rápido.

- **Giro Pesado**: Tus bolas hacen más daño mientras giran clavadas, pero el Giro sube algo más despacio.
- **Giro Veloz**: El Giro sube mucho más rápido, pero tus bolas hacen algo menos de daño.

## Rebote

Más rebotes, y las bolas que rebotan de un enemigo a otro conservan más daño.

- **Billar**: Un rebote más, pero cada rebote encadenado hace menos daño que el anterior.
- **Rebote Seco**: Tus bolas ya no rebotan en los bloques, pero saltan a dos enemigos más.

## Retorno

Tus bolas tardan menos en estar listas al volver y, con la rama llena, puedes tener una más en vuelo.

- **Doble Mano**: Una bola más en vuelo a la vez, pero tardan más en estar listas al volver.
- **Retorno Veloz**: Si impactan, tus bolas vuelven a la mano al instante, pero tienes una bola menos en vuelo (mínimo una).

## Escaneo

Más probabilidad y daño de crítico; tus críticos con bola ignoran parte de la armadura. Con la rama llena, tus críticos con bola dan el doble de Giro.

- **Ojo Frío**: El primer impacto a cada objetivo es crítico seguro (cada cierto tiempo por objetivo), pero bajas tu probabilidad de crítico general.
- **Ojo Constante**: Cada impacto seguido al mismo objetivo hace más daño; se pierde al cambiar de objetivo.

## Curva

El lanzamiento curvo (clic derecho) se curva más y tus bolas llegan más lejos. Con la rama llena, una bola curva que impacta después de doblar no se puede bloquear con escudo y hace más daño.

- **Curva Cerrada**: El lanzamiento curvo se curva el doble, pero tus bolas llegan menos lejos.
- **Bola Guiada**: Mientras una bola vuela, un clic derecho la redirige una vez hacia donde miras al instante (en vez de cargar otra). Tus bolas van algo más lentas.

# Subclases

## Energía del Caballo

![Energía del Caballo](https://lubbock247.github.io/charcaland/img/mods/clases/sub-spin_rider.png)

Gira al galope: montado (o siendo Centauro), galopar carga la Energía del Caballo; llena, tu siguiente bola sale como Ball Breaker, que atraviesa a todos los enemigos en línea sin rebotar ni clavarse, hace más daño y da el doble de Giro. Tu montura va más rápida y no la empujan. A pie, tus bolas hacen menos daño.

## Visión de Escaneo

![Visión de Escaneo](https://lubbock247.github.io/charcaland/img/mods/clases/sub-spin_scanner.png)

Lee el cuerpo del enemigo: mientras cargas un lanzamiento ves a los enemigos cercanos a través de las paredes y sus tres puntos débiles. Según dónde acierte la bola: en la pierna lo frena, en el brazo lo debilita (y un jugador no puede usar el arma un momento) y en la cabeza es crítico y lo ciega. Escanear gasta Giro. Desde el nivel 5, tus aliados ven a los enemigos que escaneas.

- **Escaneo Compartido** (nivel de subclase 5): Tus aliados cercanos también ven a través de las paredes a los enemigos que escaneas.

## Trampero de Giro

![Trampero de Giro](https://lubbock247.github.io/charcaland/img/mods/clases/sub-spin_trapper.png)

Clava sus bolas como minas: agachado, la bola se queda clavada en el suelo, en una pared o en el techo y explota cuando pasa un enemigo cerca, frenándolo. Dos minas cercanas se unen con un hilo que daña y frena a quien lo cruza, cada mina armada te da Giro y el Giro Reverso las detona en cadena, cada una más fuerte. Puedes tener menos minas a la vez.', (SELECT id FROM paginas WHERE seccion='mods' AND slug='clases'), 11, NULL);


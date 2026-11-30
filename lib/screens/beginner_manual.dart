import 'package:flutter/material.dart';

import '../widgets/demo_board.dart';
import '../widgets/rules_help.dart';
import '../widgets/step_viewer.dart';

/// Manual para principiantes: lo básico de D&D 5e, paso a paso, pensado
/// para quien no ha jugado nunca.
const List<GuideStep> kBeginnerManual = [
  GuideStep(
    icon: Icons.auto_stories,
    es: 'Cómo se juega',
    en: 'How the game works',
    bodyEs: 'Dungeons & Dragons es un juego de rol: entre todos contáis una '
        'historia. Cada jugador controla a un único personaje, su héroe. El '
        'Master (también llamado DM, «Dungeon Master») hace de narrador: '
        'describe lo que ven los personajes y controla a todos los demás, '
        'desde el posadero hasta el dragón.\n\n'
        'La partida es una conversación que se repite:\n'
        '1. El Master describe la situación.\n'
        '2. Cada jugador dice qué hace su personaje.\n'
        '3. Si el resultado no es seguro, se tiran dados.\n'
        '4. El Master cuenta lo que pasa y vuelta a empezar.\n\n'
        'No hay que ganar a nadie ni hay un final escrito: el objetivo es '
        'que la historia sea divertida para todos.',
    bodyEn: 'Dungeons & Dragons is a role-playing game: you tell a story '
        'together. Each player controls a single character, their hero. The '
        'Master (also called DM, "Dungeon Master") is the narrator: they '
        'describe what the characters see and control everyone else, from '
        'the innkeeper to the dragon.\n\n'
        'A game is a conversation that repeats:\n'
        '1. The Master describes the situation.\n'
        '2. Each player says what their character does.\n'
        '3. If the outcome is uncertain, dice are rolled.\n'
        '4. The Master tells you what happens, and it starts again.\n\n'
        'Nobody has to beat anyone and there is no written ending: the goal '
        'is a story that is fun for everyone.',
    tipEs: 'No necesitas saberte las reglas para empezar. La app hace casi '
        'todas las cuentas; tú solo decides qué hace tu personaje.',
    tipEn: 'You don\'t need to know the rules to start. The app does almost '
        'all the maths; you just decide what your character does.',
  ),
  GuideStep(
    icon: Icons.casino_outlined,
    es: 'Los dados y cómo se escriben',
    en: 'The dice and how they are written',
    bodyEs: 'Se usan dados de 4, 6, 8, 10, 12 y 20 caras. Se nombran con una '
        '«d» y el número de caras: d4, d6, d8, d10, d12 y d20. El d100 son '
        'dos d10 (uno marca las decenas y otro las unidades).\n\n'
        'Cómo se leen las tiradas:\n'
        '• «1d20» → tira un dado de 20 caras.\n'
        '• «2d6» → tira dos dados de 6 caras y suma los dos.\n'
        '• «1d8 + 3» → tira un dado de 8 caras y suma 3 al resultado.\n\n'
        'El dado más importante es el d20: casi todo lo que intentas se '
        'decide tirando 1d20 y sumando un número de tu personaje.',
    bodyEn: 'Dice with 4, 6, 8, 10, 12 and 20 sides are used. They are named '
        'with a "d" and the number of sides: d4, d6, d8, d10, d12 and d20. A '
        'd100 is two d10s (one gives the tens and the other the units).\n\n'
        'How to read rolls:\n'
        '• "1d20" → roll one 20-sided die.\n'
        '• "2d6" → roll two 6-sided dice and add them.\n'
        '• "1d8 + 3" → roll one 8-sided die and add 3.\n\n'
        'The most important die is the d20: almost everything you attempt is '
        'decided by rolling 1d20 and adding a number from your character.',
    tipEs: 'En la partida, la pestaña Dados te deja montar cualquier tirada '
        'tocando los dados y el modificador.',
    tipEn: 'In the game, the Dice tab lets you build any roll by tapping the '
        'dice and the modifier.',
  ),
  GuideStep(
    icon: Icons.person_outline,
    es: 'Tu personaje',
    en: 'Your character',
    bodyEs: 'Tu personaje se define con tres elecciones:\n\n'
        '• Raza: de qué pueblo es (humano, elfo, enano, mediano…). Da '
        'rasgos especiales, como ver en la oscuridad o resistir venenos.\n'
        '• Clase: a qué se dedica (guerrero, mago, pícaro, clérigo…). Decide '
        'cómo lucha, qué armas y armaduras sabe usar y si lanza conjuros.\n'
        '• Nivel: su experiencia, del 1 al 20. Todos empiezan en el 1 y '
        'suben al ganar puntos de experiencia (PX).\n\n'
        'En la pestaña Personajes lo creas paso a paso. La app aplica sola '
        'lo que dan la raza y la clase, y le añade el equipo inicial.',
    bodyEn: 'Your character is defined by three choices:\n\n'
        '• Race: which people they belong to (human, elf, dwarf, '
        'halfling…). It grants special traits, like seeing in the dark or '
        'resisting poison.\n'
        '• Class: what they do (fighter, wizard, rogue, cleric…). It decides '
        'how they fight, which weapons and armour they can use and whether '
        'they cast spells.\n'
        '• Level: their experience, from 1 to 20. Everyone starts at 1 and '
        'goes up by earning experience points (XP).\n\n'
        'In the Characters tab you build it step by step. The app applies '
        'what race and class give and adds the starting equipment.',
  ),
  GuideStep(
    icon: Icons.fitness_center,
    es: 'Las seis características',
    en: 'The six ability scores',
    bodyEs: 'Todo personaje tiene seis características, que indican en qué '
        'es bueno:\n\n'
        '• Fuerza (FUE): golpear cuerpo a cuerpo, levantar, trepar.\n'
        '• Destreza (DES): agilidad, puntería, esquivar, sigilo.\n'
        '• Constitución (CON): aguante y salud; da más puntos de golpe.\n'
        '• Inteligencia (INT): memoria, conocimientos, razonar.\n'
        '• Sabiduría (SAB): percepción, intuición, sentido común.\n'
        '• Carisma (CAR): convencer, engañar, liderar.\n\n'
        'Cada una tiene una puntuación (normalmente entre 8 y 18) y, a '
        'partir de ella, un modificador. El modificador es el número que '
        'sumas a los dados, no la puntuación:\n\n'
        '8–9 → −1 · 10–11 → +0 · 12–13 → +1 · 14–15 → +2 · 16–17 → +3 · '
        '18–19 → +4\n\n'
        'La app calcula los modificadores por ti.',
    bodyEn: 'Every character has six ability scores that show what they are '
        'good at:\n\n'
        '• Strength (STR): melee hits, lifting, climbing.\n'
        '• Dexterity (DEX): agility, aim, dodging, stealth.\n'
        '• Constitution (CON): stamina and health; gives more hit points.\n'
        '• Intelligence (INT): memory, knowledge, reasoning.\n'
        '• Wisdom (WIS): perception, insight, common sense.\n'
        '• Charisma (CHA): persuading, deceiving, leading.\n\n'
        'Each has a score (usually between 8 and 18) and, from it, a '
        'modifier. The modifier is the number you add to the dice, not the '
        'score:\n\n'
        '8–9 → −1 · 10–11 → +0 · 12–13 → +1 · 14–15 → +2 · 16–17 → +3 · '
        '18–19 → +4\n\n'
        'The app works out the modifiers for you.',
  ),
  GuideStep(
    icon: Icons.star_outline,
    es: 'Competencia y habilidades',
    en: 'Proficiency and skills',
    bodyEs: 'Ser «competente» en algo significa que tu personaje está '
        'entrenado en ello. Cuando tiras algo en lo que eres competente, '
        'sumas además tu bonificador de competencia (BC): +2 a nivel 1, y '
        'sube a +3, +4… según el nivel.\n\n'
        'Las habilidades son tareas concretas ligadas a una característica, '
        'por ejemplo Atletismo (FUE), Sigilo (DES), Percepción (SAB) o '
        'Persuasión (CAR). Tu clase y tu raza te dan competencia en algunas.'
        '\n\nEjemplo: con Destreza 16 (+3) y competencia en Sigilo a nivel 1, '
        'para esconderte tiras 1d20 + 3 + 2.',
    bodyEn: 'Being "proficient" in something means your character is trained '
        'in it. When you roll something you\'re proficient in, you also add '
        'your proficiency bonus (PB): +2 at level 1, rising to +3, +4… with '
        'level.\n\n'
        'Skills are specific tasks tied to an ability, for example '
        'Athletics (STR), Stealth (DEX), Perception (WIS) or Persuasion '
        '(CHA). Your class and race make you proficient in some of them.\n\n'
        'Example: with Dexterity 16 (+3) and proficiency in Stealth at level '
        '1, to hide you roll 1d20 + 3 + 2.',
  ),
  GuideStep(
    icon: Icons.flag_outlined,
    es: 'La tirada de d20',
    en: 'The d20 roll',
    bodyEs: 'Cuando intentas algo cuyo resultado no es seguro, se hace '
        'siempre igual: tiras 1d20, sumas tus modificadores y comparas el '
        'total con un número objetivo. Si lo igualas o lo superas, lo '
        'consigues.\n\n'
        'Hay tres tipos de tirada:\n'
        '• Prueba de característica: para hacer algo (saltar un foso, '
        'abrir una cerradura). El objetivo es la CD, que fija el Master: '
        'fácil 10, normal 15, difícil 20.\n'
        '• Tirada de ataque: para golpear. El objetivo es la CA del '
        'enemigo.\n'
        '• Tirada de salvación (TS): para resistir algo que te pasa (un '
        'veneno, una explosión, un hechizo). El objetivo es una CD.\n\n'
        'Ejemplo: para saltar un foso (CD 15) tiras 1d20 + 2 de Atletismo. '
        'Sacas 14: 14 + 2 = 16, lo consigues.',
    bodyEn: 'When you try something with an uncertain outcome, it always '
        'works the same way: roll 1d20, add your modifiers and compare the '
        'total with a target number. If you meet or beat it, you succeed.\n\n'
        'There are three kinds of roll:\n'
        '• Ability check: to do something (jump a pit, pick a lock). The '
        'target is the DC, set by the Master: easy 10, normal 15, hard 20.\n'
        '• Attack roll: to hit. The target is the enemy\'s AC.\n'
        '• Saving throw (ST): to resist something happening to you (a '
        'poison, an explosion, a spell). The target is a DC.\n\n'
        'Example: to jump a pit (DC 15) you roll 1d20 + 2 for Athletics. You '
        'get 14: 14 + 2 = 16, you make it.',
  ),
  GuideStep(
    icon: Icons.unfold_more,
    es: 'Ventaja y desventaja',
    en: 'Advantage and disadvantage',
    bodyEs: 'A veces la situación te favorece o te perjudica. En lugar de '
        'sumar o restar números, se tiran dos d20:\n\n'
        '• Con ventaja te quedas el resultado más alto.\n'
        '• Con desventaja te quedas el más bajo.\n\n'
        'Ejemplos: atacar a alguien que está tumbado o que no te ve da '
        'ventaja. Atacar algo que no ves, o disparar desde muy lejos, da '
        'desventaja. Si tienes las dos a la vez, se anulan y tiras normal.',
    bodyEn: 'Sometimes the situation helps or hinders you. Instead of adding '
        'or subtracting numbers, you roll two d20s:\n\n'
        '• With advantage you keep the higher result.\n'
        '• With disadvantage you keep the lower one.\n\n'
        'Examples: attacking someone who is prone or can\'t see you gives '
        'advantage. Attacking something you can\'t see, or shooting from very '
        'far, gives disadvantage. If you have both, they cancel out and you '
        'roll normally.',
    tipEs: 'Todas las tiradas de la app tienen el selector Normal / Ventaja / '
        'Desventaja.',
    tipEn: 'Every roll in the app has the Normal / Advantage / Disadvantage '
        'selector.',
  ),
  GuideStep(
    icon: Icons.format_list_numbered,
    es: 'El combate: iniciativa, rondas y turnos',
    en: 'Combat: initiative, rounds and turns',
    bodyEs: 'Cuando empieza una pelea, el juego se ordena para que nadie '
        'hable a la vez:\n\n'
        '1. Todos tiran iniciativa: 1d20 + modificador de Destreza.\n'
        '2. Se actúa por orden, del resultado más alto al más bajo.\n'
        '3. Cuando todos han actuado, termina la ronda (unos 6 segundos '
        'dentro del juego) y empieza otra en el mismo orden.\n\n'
        'En la app, el Master inicia el combate y cada jugador tira su '
        'iniciativa desde la pestaña Iniciativa. La ficha de quien tiene el '
        'turno lleva un borde dorado y arriba aparece «¡Tu turno!».',
    bodyEn: 'When a fight starts, the game is put in order so nobody talks at '
        'once:\n\n'
        '1. Everyone rolls initiative: 1d20 + Dexterity modifier.\n'
        '2. Turns go in order, from highest to lowest.\n'
        '3. When everyone has acted, the round ends (about 6 seconds in the '
        'game) and another begins in the same order.\n\n'
        'In the app, the Master starts combat and each player rolls '
        'initiative from the Initiative tab. The token whose turn it is has '
        'a gold border and "Your turn!" appears at the top.',
    scene: DemoScene(
      cols: 8,
      rows: 5,
      tokens: [
        DemoToken(2, 2, Colors.indigo, 'A', turn: true),
        DemoToken(5, 1, Colors.red, 'O'),
        DemoToken(5, 3, Colors.red, 'O'),
      ],
    ),
  ),
  GuideStep(
    icon: Icons.directions_walk,
    es: 'Qué puedes hacer en tu turno',
    en: 'What you can do on your turn',
    bodyEs: 'En tu turno puedes hacer, en el orden que quieras:\n\n'
        '• Moverte hasta tu velocidad. La mayoría tiene 30 pies, que son 6 '
        'casillas (cada casilla mide 5 pies). Puedes partir el movimiento: '
        'andar, atacar y seguir andando.\n'
        '• Una acción: atacar, lanzar un conjuro, correr, esquivar, ayudar '
        'a un aliado, esconderte…\n'
        '• Una acción adicional, solo si un rasgo o un conjuro te da una.\n\n'
        'Además tienes una reacción por ronda, que se usa cuando pasa algo, '
        'incluso fuera de tu turno. La más común es el ataque de '
        'oportunidad: si un enemigo se aleja de ti, le atacas una vez.\n\n'
        'Ejemplo de turno: te acercas 4 casillas al orco, le atacas con la '
        'espada y retrocedes 2 casillas.',
    bodyEn: 'On your turn you can do, in any order:\n\n'
        '• Move up to your speed. Most characters have 30 feet, which is 6 '
        'squares (each square is 5 feet). You can split your movement: walk, '
        'attack and keep walking.\n'
        '• One action: attack, cast a spell, Dash, Dodge, Help an ally, '
        'Hide…\n'
        '• One bonus action, only if a feature or spell gives you one.\n\n'
        'You also have one reaction per round, used when something happens, '
        'even outside your turn. The most common is the opportunity attack: '
        'if an enemy moves away from you, you attack it once.\n\n'
        'Example turn: you move 4 squares to the orc, hit it with your sword '
        'and step back 2 squares.',
    scene: DemoScene(
      cols: 9,
      rows: 6,
      walls: {'4_0', '4_1', '4_2'},
      tokens: [DemoToken(1, 3, Colors.indigo, 'A', turn: true)],
      reach: {
        '0_0', '1_0', '2_0', '3_0', '0_1', '1_1', '2_1', '3_1', '0_2', '1_2',
        '2_2', '3_2', '0_3', '2_3', '3_3', '4_3', '5_3', '0_4', '1_4', '2_4',
        '3_4', '4_4', '5_4', '0_5', '1_5', '2_5', '3_5', '4_5', '5_5',
      },
    ),
    tipEs: 'En la partida, la pestaña Acciones tiene una casilla para cada '
        'cosa y el botón ⓘ explica qué hace. Lo verde del mapa es hasta '
        'dónde llegas con el movimiento que te queda.',
    tipEn: 'In the game, the Actions tab has a checkbox for each one and the '
        'ⓘ button explains it. The green area on the map is how far you can '
        'go with the movement you have left.',
  ),
  GuideStep(
    icon: Icons.gps_fixed,
    es: 'Atacar y hacer daño',
    en: 'Attacking and dealing damage',
    bodyEs: 'Atacar se hace en dos tiradas:\n\n'
        '1. Tirada de ataque: 1d20 + tu bonificador de ataque. Si iguala o '
        'supera la CA del enemigo, le das.\n'
        '2. Tirada de daño: los dados del arma + tu modificador. Lo que '
        'salga se resta de los PG del enemigo.\n\n'
        'Ejemplo: con una espada larga y Fuerza +3 a nivel 1, atacas con '
        '1d20 + 5 (3 de Fuerza + 2 de competencia). El orco tiene CA 13 y '
        'sacas un 10: 10 + 5 = 15, le das. El daño es 1d8 + 3.\n\n'
        'Si en el d20 sale un 20 (un «20 natural»), es un crítico: aciertas '
        'siempre y tiras el doble de dados de daño. Un 1 natural es un fallo '
        'automático.',
    bodyEn: 'An attack takes two rolls:\n\n'
        '1. Attack roll: 1d20 + your attack bonus. If it meets or beats the '
        'enemy\'s AC, you hit.\n'
        '2. Damage roll: the weapon\'s dice + your modifier. The result is '
        'taken off the enemy\'s HP.\n\n'
        'Example: with a longsword and Strength +3 at level 1, you attack '
        'with 1d20 + 5 (3 for Strength + 2 for proficiency). The orc has AC '
        '13 and you roll a 10: 10 + 5 = 15, you hit. Damage is 1d8 + 3.\n\n'
        'If the d20 shows a 20 (a "natural 20"), it\'s a critical hit: you '
        'always hit and roll twice the damage dice. A natural 1 is an '
        'automatic miss.',
    tipEs: 'En la pestaña Armas eliges el arma y la app hace las dos '
        'tiradas por ti.',
    tipEn: 'In the Weapons tab you choose the weapon and the app makes both '
        'rolls for you.',
  ),
  GuideStep(
    icon: Icons.favorite_outline,
    es: 'Puntos de golpe y caer a 0',
    en: 'Hit points and dropping to 0',
    bodyEs: 'Los puntos de golpe (PG) miden cuánto daño aguantas antes de '
        'caer. El daño los resta y la curación los devuelve, sin pasar de tu '
        'máximo.\n\n'
        'Si llegas a 0 PG caes inconsciente, pero no mueres todavía. En cada '
        'uno de tus turnos haces una tirada de salvación contra la muerte '
        '(1d20, sin sumar nada):\n'
        '• 10 o más: un éxito.\n'
        '• Menos de 10: un fallo.\n'
        '• Un 1: cuenta como dos fallos.\n'
        '• Un 20: te levantas con 1 PG.\n\n'
        'Con tres éxitos te estabilizas (sigues inconsciente, pero ya no '
        'tiras). Con tres fallos, el personaje muere. Cualquier curación te '
        'levanta al momento.',
    bodyEn: 'Hit points (HP) measure how much damage you can take before you '
        'fall. Damage reduces them and healing restores them, never above '
        'your maximum.\n\n'
        'At 0 HP you fall unconscious, but you don\'t die yet. On each of '
        'your turns you make a death saving throw (1d20, adding nothing):\n'
        '• 10 or more: a success.\n'
        '• Under 10: a failure.\n'
        '• A 1: counts as two failures.\n'
        '• A 20: you get up with 1 HP.\n\n'
        'With three successes you stabilise (still unconscious, but no more '
        'rolls). With three failures, the character dies. Any healing gets '
        'you up at once.',
  ),
  GuideStep(
    icon: Icons.auto_fix_high,
    es: 'Conjuros',
    en: 'Spells',
    bodyEs: 'Los magos, clérigos, bardos y otras clases lanzan conjuros.\n\n'
        '• Trucos (conjuros de nivel 0): se lanzan siempre que quieras.\n'
        '• Conjuros de nivel 1 o más: cada uno gasta un espacio de conjuro '
        'de ese nivel o superior. Los espacios se recuperan con un descanso '
        'largo.\n\n'
        'Algunos conjuros piden una tirada de ataque de conjuro, como un '
        'ataque normal. Otros obligan al objetivo a hacer una tirada de '
        'salvación contra tu CD de conjuros.\n\n'
        'Clérigos, druidas, paladines y magos preparan cada día qué conjuros '
        'llevan de entre los que conocen. Los conjuros marcados con '
        '«Concentración» duran mientras no pierdas la concentración, y solo '
        'puedes mantener uno a la vez.',
    bodyEn: 'Wizards, clerics, bards and other classes cast spells.\n\n'
        '• Cantrips (level 0 spells): you can cast them whenever you want.\n'
        '• Level 1+ spells: each one uses a spell slot of that level or '
        'higher. Slots come back with a long rest.\n\n'
        'Some spells need a spell attack roll, like a normal attack. Others '
        'force the target to make a saving throw against your spell save '
        'DC.\n\n'
        'Clerics, druids, paladins and wizards prepare each day which spells '
        'they carry from those they know. Spells marked "Concentration" last '
        'while you keep your concentration, and you can only keep one at a '
        'time.',
    tipEs: 'En la pestaña Hechizos ves tus espacios y lanzas cada conjuro '
        'con un botón.',
    tipEn: 'In the Spells tab you see your slots and cast each spell with '
        'one button.',
  ),
  GuideStep(
    icon: Icons.bedtime_outlined,
    es: 'Descansar y subir de nivel',
    en: 'Resting and levelling up',
    bodyEs: '• Descanso corto (1 hora): puedes gastar dados de golpe para '
        'curarte. Cada dado de golpe que gastes cura su resultado más tu '
        'modificador de Constitución.\n'
        '• Descanso largo (8 horas): recuperas todos los PG, los espacios de '
        'conjuro y la mitad de tus dados de golpe.\n\n'
        'Al ganar suficientes PX subes de nivel: más PG, a veces un '
        'bonificador de competencia mayor y nuevos rasgos de clase. Edita el '
        'nivel de tu personaje y la app recalcula el resto.',
    bodyEn: '• Short rest (1 hour): you can spend hit dice to heal. Each hit '
        'die you spend heals its result plus your Constitution modifier.\n'
        '• Long rest (8 hours): you regain all HP, your spell slots and half '
        'your hit dice.\n\n'
        'With enough XP you level up: more HP, sometimes a higher '
        'proficiency bonus and new class features. Edit your character\'s '
        'level and the app recalculates the rest.',
  ),
  GuideStep(
    icon: Icons.abc,
    es: 'Abreviaturas más comunes',
    en: 'Most common abbreviations',
    bodyEs: 'Estas son las que más vas a ver en la ficha y en el Libro:\n\n'
        '• d20, 2d6… → dados (número de dados + «d» + caras).\n'
        '• FUE, DES, CON, INT, SAB, CAR → las seis características.\n'
        '• mod. → modificador (lo que sumas a la tirada).\n'
        '• BC → bonificador de competencia.\n'
        '• CA → Clase de Armadura: lo difícil que es darte.\n'
        '• PG → puntos de golpe: tu vida.\n'
        '• CD → Clase de Dificultad: el número que hay que igualar.\n'
        '• TS → tirada de salvación.\n'
        '• PX → puntos de experiencia.\n'
        '• VD → valor de desafío: lo peligroso que es un monstruo.\n'
        '• PJ / PNJ → personaje jugador / personaje no jugador (los que '
        'lleva el Master).\n'
        '• DM → el Master.\n'
        '• pies → distancia; 5 pies = 1 casilla.\n'
        '• po, pp, pc → piezas de oro, plata y cobre.\n\n'
        'En el apartado Manual del Libro tienes el glosario completo.',
    bodyEn: 'These are the ones you\'ll see most on the sheet and in the Book:'
        '\n\n'
        '• d20, 2d6… → dice (number of dice + "d" + sides).\n'
        '• STR, DEX, CON, INT, WIS, CHA → the six ability scores.\n'
        '• mod. → modifier (what you add to the roll).\n'
        '• PB → proficiency bonus.\n'
        '• AC → Armour Class: how hard you are to hit.\n'
        '• HP → hit points: your health.\n'
        '• DC → Difficulty Class: the number you must reach.\n'
        '• ST → saving throw.\n'
        '• XP → experience points.\n'
        '• CR → challenge rating: how dangerous a monster is.\n'
        '• PC / NPC → player character / non-player character (played by '
        'the Master).\n'
        '• DM → the Master.\n'
        '• ft → feet (distance); 5 ft = 1 square.\n'
        '• gp, sp, cp → gold, silver and copper pieces.\n\n'
        'The Manual section of the Book has the full glossary.',
  ),
  GuideStep(
    icon: Icons.tips_and_updates_outlined,
    es: 'Consejos para tu primera partida',
    en: 'Tips for your first game',
    bodyEs: '• Di lo que quiere hacer tu personaje, no la regla: «salto sobre '
        'la mesa y ataco al orco». El Master te dirá qué tirar.\n'
        '• Trabajad en equipo: con la acción Ayudar, un aliado tira con '
        'ventaja.\n'
        '• Huir o negociar también son opciones; no todo se resuelve '
        'luchando.\n'
        '• Si dudas, pregunta al Master o busca en el Libro.\n'
        '• Lo importante es pasarlo bien: el Master puede adaptar las '
        'reglas a la mesa.',
    bodyEn: '• Say what your character wants to do, not the rule: "I leap '
        'onto the table and attack the orc". The Master will tell you what '
        'to roll.\n'
        '• Work as a team: with the Help action, an ally rolls with '
        'advantage.\n'
        '• Running away or talking are options too; not everything is solved '
        'by fighting.\n'
        '• When in doubt, ask the Master or look in the Book.\n'
        '• Having fun is what matters: the Master can adapt the rules to the '
        'table.',
  ),
];

/// Una entrada del glosario de abreviaturas.
class GlossaryEntry {
  const GlossaryEntry(this.es, this.en, this.nameEs, this.nameEn, this.textEs,
      this.textEn);

  /// Abreviatura en cada idioma
  final String es;
  final String en;

  /// Qué significa
  final String nameEs;
  final String nameEn;

  /// Para qué sirve
  final String textEs;
  final String textEn;
}

/// Glosario de las abreviaturas más comunes de D&D 5e.
const List<GlossaryEntry> kGlossary = [
  GlossaryEntry('d4, d6, d8, d10, d12, d20, d100', 'd4, d6, d8, d10, d12, d20, d100',
      'Dados', 'Dice',
      'La «d» va seguida del número de caras. «2d6» son dos dados de 6 caras '
          'sumados; «1d8+3», un dado de 8 caras más 3.',
      'The "d" is followed by the number of sides. "2d6" is two 6-sided dice '
          'added together; "1d8+3", one 8-sided die plus 3.'),
  GlossaryEntry('FUE', 'STR', 'Fuerza', 'Strength',
      'Golpes cuerpo a cuerpo, cargar peso, trepar, nadar.',
      'Melee hits, carrying weight, climbing, swimming.'),
  GlossaryEntry('DES', 'DEX', 'Destreza', 'Dexterity',
      'Agilidad, puntería, iniciativa, sigilo y la CA con armadura ligera.',
      'Agility, aim, initiative, stealth and AC in light armour.'),
  GlossaryEntry('CON', 'CON', 'Constitución', 'Constitution',
      'Aguante y salud. Suma PG en cada nivel y ayuda a mantener la '
          'concentración.',
      'Stamina and health. Adds HP every level and helps keep '
          'concentration.'),
  GlossaryEntry('INT', 'INT', 'Inteligencia', 'Intelligence',
      'Memoria y conocimientos (Arcanos, Historia, Investigación). Es la '
          'característica de los magos.',
      'Memory and knowledge (Arcana, History, Investigation). The wizard\'s '
          'ability.'),
  GlossaryEntry('SAB', 'WIS', 'Sabiduría', 'Wisdom',
      'Percepción, intuición, medicina, supervivencia. Es la de clérigos y '
          'druidas.',
      'Perception, insight, medicine, survival. The ability of clerics and '
          'druids.'),
  GlossaryEntry('CAR', 'CHA', 'Carisma', 'Charisma',
      'Persuadir, engañar, intimidar, actuar. Es la de bardos, brujos, '
          'hechiceros y paladines.',
      'Persuading, deceiving, intimidating, performing. The ability of bards, '
          'warlocks, sorcerers and paladins.'),
  GlossaryEntry('mod.', 'mod.', 'Modificador', 'Modifier',
      'El número que sale de cada característica y que se suma a las '
          'tiradas: (puntuación − 10) ÷ 2, redondeando hacia abajo.',
      'The number derived from each ability score and added to rolls: '
          '(score − 10) ÷ 2, rounded down.'),
  GlossaryEntry('BC', 'PB', 'Bonificador de competencia', 'Proficiency bonus',
      'Se suma a lo que tu personaje sabe hacer bien: +2 a nivel 1, +3 a '
          'nivel 5, +4 a nivel 9, +5 a nivel 13 y +6 a nivel 17.',
      'Added to what your character is trained in: +2 at level 1, +3 at '
          'level 5, +4 at level 9, +5 at level 13 and +6 at level 17.'),
  GlossaryEntry('CA', 'AC', 'Clase de Armadura', 'Armour Class',
      'Lo difícil que es acertarte. Un ataque te da si su total iguala o '
          'supera tu CA.',
      'How hard you are to hit. An attack hits if its total meets or beats '
          'your AC.'),
  GlossaryEntry('PG', 'HP', 'Puntos de golpe', 'Hit points',
      'Tu vida. A 0 PG caes inconsciente y haces salvaciones de muerte.',
      'Your health. At 0 HP you fall unconscious and make death saves.'),
  GlossaryEntry('PG temp.', 'Temp HP', 'Puntos de golpe temporales',
      'Temporary hit points',
      'Un colchón extra que se pierde antes que los PG normales. No se suman '
          'entre sí ni se curan.',
      'An extra buffer lost before normal HP. They don\'t stack and can\'t '
          'be healed.'),
  GlossaryEntry('DG', 'HD', 'Dados de golpe', 'Hit dice',
      'Uno por nivel. Se gastan en un descanso corto para curarte.',
      'One per level. Spend them on a short rest to heal.'),
  GlossaryEntry('CD', 'DC', 'Clase de Dificultad', 'Difficulty Class',
      'El número que hay que igualar o superar en una prueba o salvación. '
          'Fácil 10, normal 15, difícil 20.',
      'The number to meet or beat on a check or saving throw. Easy 10, normal '
          '15, hard 20.'),
  GlossaryEntry('TS', 'ST', 'Tirada de salvación', 'Saving throw',
      'Tirada para resistir algo que te pasa: un veneno, una trampa, un '
          'conjuro. Cada clase es competente en dos.',
      'A roll to resist something happening to you: a poison, a trap, a '
          'spell. Each class is proficient in two.'),
  GlossaryEntry('CD de conjuros', 'Spell save DC', 'CD de salvación de conjuros',
      'Spell save DC',
      'La CD que deben superar los objetivos de tus conjuros: 8 + BC + '
          'modificador de tu característica de lanzamiento.',
      'The DC your spell targets must beat: 8 + PB + your spellcasting '
          'ability modifier.'),
  GlossaryEntry('PX', 'XP', 'Puntos de experiencia', 'Experience points',
      'Se ganan venciendo retos. Al llegar a cierta cantidad subes de nivel.',
      'Earned by overcoming challenges. At certain totals you level up.'),
  GlossaryEntry('VD', 'CR', 'Valor de desafío', 'Challenge rating',
      'Lo peligroso que es un monstruo. Un grupo de cuatro personajes de un '
          'nivel suele poder con un monstruo de VD igual a ese nivel.',
      'How dangerous a monster is. A party of four characters of a given level '
          'can usually handle a monster of that CR.'),
  GlossaryEntry('nv.', 'lv.', 'Nivel', 'Level',
      'Del personaje (1 a 20) o de un conjuro (0 a 9; el 0 son los trucos).',
      'Of a character (1 to 20) or of a spell (0 to 9; 0 are cantrips).'),
  GlossaryEntry('PJ', 'PC', 'Personaje jugador', 'Player character',
      'Un personaje que lleva un jugador.',
      'A character played by a player.'),
  GlossaryEntry('PNJ', 'NPC', 'Personaje no jugador', 'Non-player character',
      'Cualquier otro personaje: los lleva el Master.',
      'Any other character: the Master plays them.'),
  GlossaryEntry('DM / Master', 'DM / Master', 'Dungeon Master', 'Dungeon Master',
      'Quien narra la historia, describe el mundo y aplica las reglas.',
      'The person who tells the story, describes the world and applies the '
          'rules.'),
  GlossaryEntry('pies', 'ft', 'Pies (distancia)', 'Feet (distance)',
      'Unidad de distancia. 5 pies = 1 casilla del mapa ≈ 1,5 metros.',
      'Unit of distance. 5 ft = 1 map square ≈ 1.5 metres.'),
  GlossaryEntry('po, pp, pc, pe, ppt', 'gp, sp, cp, ep, pp', 'Monedas', 'Coins',
      'Piezas de oro, plata, cobre, electro y platino. 1 po = 10 pp = 100 pc.',
      'Gold, silver, copper, electrum and platinum pieces. 1 gp = 10 sp = 100 '
          'cp.'),
  GlossaryEntry('SRD', 'SRD', 'Documento de referencia del sistema',
      'System Reference Document',
      'Las reglas básicas de D&D 5e que se pueden usar libremente. De ahí '
          'salen las clases, razas, hechizos y monstruos de la app.',
      'The basic D&D 5e rules that can be used freely. The app\'s classes, '
          'races, spells and monsters come from it.'),
];

/// Pantalla con el glosario completo de abreviaturas.
class GlossaryScreen extends StatelessWidget {
  const GlossaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final en = bi('es', 'en') == 'en';
    return Scaffold(
      appBar: AppBar(title: Text(bi('Abreviaturas', 'Abbreviations'))),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: kGlossary.length,
            itemBuilder: (context, i) {
              final g = kGlossary[i];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: scheme.primaryContainer,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              en ? g.en : g.es,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          Text(
                            en ? g.nameEn : g.nameEs,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(en ? g.textEn : g.textEs),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Apartado «Manual» del Libro: capítulos del manual y glosario.
class ManualView extends StatelessWidget {
  const ManualView({super.key});

  void _open(BuildContext context, int start) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StepViewerScreen(
          title: bi('Manual para principiantes', 'Beginner\'s manual'),
          steps: kBeginnerManual,
          initial: start,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Card(
              color: scheme.primaryContainer,
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: Icon(Icons.school_outlined,
                    size: 36, color: scheme.onPrimaryContainer),
                title: Text(
                  bi('Manual para principiantes', 'Beginner\'s manual'),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                subtitle: Text(
                  bi('Lo básico para jugar a D&D, paso a paso.',
                      'The basics of playing D&D, step by step.'),
                  style: TextStyle(color: scheme.onPrimaryContainer),
                ),
                trailing: FilledButton(
                  onPressed: () => _open(context, 0),
                  child: Text(bi('Empezar', 'Start')),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.abc, size: 32),
                title: Text(
                    bi('Glosario de abreviaturas', 'Abbreviations glossary'),
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(bi('CA, PG, CD, VD, TS… qué significa cada una.',
                    'AC, HP, DC, CR, ST… what each one means.')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GlossaryScreen()),
                ),
              ),
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < kBeginnerManual.length; i++)
              Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text('${i + 1}')),
                  title: Text(kBeginnerManual[i].title),
                  trailing: Icon(kBeginnerManual[i].icon),
                  onTap: () => _open(context, i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

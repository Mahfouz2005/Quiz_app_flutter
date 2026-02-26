import 'dart:math';

class Question {
  final String id;
  final String text;
  final List<String> options;
  final int correctOptionIndex;
  final String domain;
  final String explanation;
  final int difficulty; // 1-3 (Facile, Moyen, Difficile)

  Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctOptionIndex,
    required this.domain,
    required this.explanation,
    required this.difficulty,
  });

  // Questions par défaut pour chaque domaine (20 questions chacun)
  static Map<String, List<Question>> getQuestionsByDomain() {
    return {
      'Mathématiques': [
        Question(
          id: 'math1',
          text: 'Quelle est la valeur de π (pi) arrondie à 2 décimales ?',
          options: ['3,14', '3,16', '3,12'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: 'π ≈ 3,14159..., donc arrondi à 2 décimales donne 3,14',
          difficulty: 1,
        ),
        Question(
          id: 'math2',
          text: 'Combien font 12 × 8 ?',
          options: ['86', '96', '106'],
          correctOptionIndex: 1,
          domain: 'Mathématiques',
          explanation: '12 × 8 = 96',
          difficulty: 1,
        ),
        Question(
          id: 'math3',
          text: 'Quelle est la racine carrée de 144 ?',
          options: ['16', '14', '12'],
          correctOptionIndex: 2,
          domain: 'Mathématiques',
          explanation: '12 × 12 = 144',
          difficulty: 1,
        ),
        Question(
          id: 'math4',
          text: 'Si x + 5 = 12, que vaut x ?',
          options: ['6', '7', '8'],
          correctOptionIndex: 1,
          domain: 'Mathématiques',
          explanation: 'x = 12 - 5 = 7',
          difficulty: 1,
        ),
        Question(
          id: 'math5',
          text: 'Quel est le périmètre d\'un carré de côté 6 cm ?',
          options: ['12 cm', '36 cm', '24 cm'],
          correctOptionIndex: 2,
          domain: 'Mathématiques',
          explanation: 'Périmètre = 4 × côté = 4 × 6 = 24 cm',
          difficulty: 1,
        ),
        Question(
          id: 'math6',
          text: 'Combien font 15% de 200 ?',
          options: ['25', '30', '35'],
          correctOptionIndex: 1,
          domain: 'Mathématiques',
          explanation: '15% de 200 = (15/100) × 200 = 30',
          difficulty: 2,
        ),
        Question(
          id: 'math7',
          text: 'Quelle est la médiane de la série : 3, 7, 9, 12, 15 ?',
          options: ['7', '9', '12'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: 'La médiane est la valeur centrale : 9',
          difficulty: 2,
        ),
        Question(
          id: 'math8',
          text: 'Résoudre : 2x + 3 = 11',
          options: ['5', '3', '4'],
          correctOptionIndex: 2,
          domain: 'Mathématiques',
          explanation: '2x = 8, donc x = 4',
          difficulty: 1,
        ),
        Question(
          id: 'math9',
          text:
              'Quelle est l\'aire d\'un triangle de base 8 cm et hauteur 5 cm ?',
          options: ['20 cm²', '40 cm²', '13 cm²'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: 'Aire = (base × hauteur)/2 = (8 × 5)/2 = 20 cm²',
          difficulty: 2,
        ),
        Question(
          id: 'math10',
          text: 'Combien de degrés dans un angle droit ?',
          options: ['90°', '180°', '45°'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: 'Un angle droit mesure exactement 90 degrés',
          difficulty: 1,
        ),
        Question(
          id: 'math11',
          text: 'Quel est le résultat de 2⁴ ?',
          options: ['32', '8', '16'],
          correctOptionIndex: 2,
          domain: 'Mathématiques',
          explanation: '2⁴ = 2 × 2 × 2 × 2 = 16',
          difficulty: 1,
        ),
        Question(
          id: 'math12',
          text:
              'Si un livre coûte 25€ avec une réduction de 20%, quel est le prix final ?',
          options: ['18€', '22€', '20€'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: 'Réduction = 25 × 0,20 = 5€, prix final = 25 - 5 = 20€',
          difficulty: 2,
        ),
        Question(
          id: 'math13',
          text:
              'Quelle est la probabilité d\'obtenir un 6 avec un dé à 6 faces ?',
          options: ['1/2', '1/3', '1/6'],
          correctOptionIndex: 2,
          domain: 'Mathématiques',
          explanation: 'Une chance sur 6 = 1/6',
          difficulty: 2,
        ),
        Question(
          id: 'math14',
          text: 'Résoudre : 3(x - 2) = 15',
          options: ['5', '7', '9'],
          correctOptionIndex: 1,
          domain: 'Mathématiques',
          explanation: '3x - 6 = 15, 3x = 21, x = 7',
          difficulty: 3,
        ),
        Question(
          id: 'math15',
          text: 'Quel est le volume d\'un cube de côté 3 cm ?',
          options: ['27 cm³', '9 cm³', '18 cm³'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: 'Volume = côté³ = 3³ = 27 cm³',
          difficulty: 2,
        ),
        Question(
          id: 'math16',
          text: 'Combien font 7! (factorielle 7) ?',
          options: ['720', '120', '5040'],
          correctOptionIndex: 2,
          domain: 'Mathématiques',
          explanation: '7! = 7 × 6 × 5 × 4 × 3 × 2 × 1 = 5040',
          difficulty: 3,
        ),
        Question(
          id: 'math17',
          text: 'Quelle est la dérivée de x² ?',
          options: ['2', 'x', '2x'],
          correctOptionIndex: 2,
          domain: 'Mathématiques',
          explanation: 'La dérivée de x² est 2x',
          difficulty: 3,
        ),
        Question(
          id: 'math18',
          text: 'Si 5 stylos coûtent 7,50€, combien coûtent 8 stylos ?',
          options: ['12€', '10€', '14€'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: 'Prix unitaire = 7,50/5 = 1,50€, 8 × 1,50 = 12€',
          difficulty: 2,
        ),
        Question(
          id: 'math19',
          text: 'Quelle est la somme des angles d\'un triangle ?',
          options: ['180°', '360°', '90°'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: 'La somme des angles d\'un triangle est toujours 180°',
          difficulty: 1,
        ),
        Question(
          id: 'math20',
          text: 'Convertir 0,75 en fraction',
          options: ['3/4', '1/2', '2/3'],
          correctOptionIndex: 0,
          domain: 'Mathématiques',
          explanation: '0,75 = 75/100 = 3/4',
          difficulty: 1,
        ),
      ],

      'Sciences': [
        Question(
          id: 'sci1',
          text: 'Quel est l\'atome le plus léger ?',
          options: ['Hélium', 'Hydrogène', 'Oxygène'],
          correctOptionIndex: 1,
          domain: 'Sciences',
          explanation:
              'L\'hydrogène a un seul proton, c\'est l\'atome le plus léger',
          difficulty: 1,
        ),
        Question(
          id: 'sci2',
          text: 'Quelle est la vitesse de la lumière ?',
          options: ['1 million km/s', '150 000 km/s', '300 000 km/s'],
          correctOptionIndex: 2,
          domain: 'Sciences',
          explanation:
              'La lumière se déplace à environ 300 000 km/s dans le vide',
          difficulty: 2,
        ),
        Question(
          id: 'sci3',
          text: 'Quel est le symbole chimique de l\'or ?',
          options: ['Au', 'Ag', 'Fe'],
          correctOptionIndex: 0,
          domain: 'Sciences',
          explanation: 'Au vient du latin "Aurum"',
          difficulty: 1,
        ),
        Question(
          id: 'sci4',
          text: 'Combien de planètes dans notre système solaire ?',
          options: ['7', '9', '8'],
          correctOptionIndex: 2,
          domain: 'Sciences',
          explanation:
              'Depuis 2006, il y a 8 planètes (Pluton n\'est plus considérée comme planète)',
          difficulty: 1,
        ),
        Question(
          id: 'sci5',
          text: 'Quel est l\'organe le plus grand du corps humain ?',
          options: ['Le foie', 'La peau', 'Les intestins'],
          correctOptionIndex: 1,
          domain: 'Sciences',
          explanation: 'La peau est le plus grand organe du corps humain',
          difficulty: 1,
        ),
        Question(
          id: 'sci6',
          text: 'Quel est l\'animal le plus rapide sur terre ?',
          options: ['Guépard', 'Lion', 'Antilope'],
          correctOptionIndex: 0,
          domain: 'Sciences',
          explanation: 'Le guépard peut atteindre 120 km/h',
          difficulty: 1,
        ),
        Question(
          id: 'sci7',
          text: 'Quel gaz les plantes absorbent-elles pour la photosynthèse ?',
          options: ['N₂', 'O₂', 'CO₂'],
          correctOptionIndex: 2,
          domain: 'Sciences',
          explanation: 'Les plantes absorbent le dioxyde de carbone (CO₂)',
          difficulty: 1,
        ),
        Question(
          id: 'sci8',
          text: 'Quelle est la formule chimique de l\'eau ?',
          options: ['CO₂', 'H₂O', 'NaCl'],
          correctOptionIndex: 1,
          domain: 'Sciences',
          explanation:
              'L\'eau est composée de 2 atomes d\'hydrogène et 1 atome d\'oxygène',
          difficulty: 1,
        ),
        Question(
          id: 'sci9',
          text: 'Quel est le plus grand organe du corps humain ?',
          options: ['Le foie', 'La peau', 'Le cœur'],
          correctOptionIndex: 1,
          domain: 'Sciences',
          explanation:
              'La peau est le plus grand organe, avec une surface d\'environ 2 m²',
          difficulty: 1,
        ),
        Question(
          id: 'sci10',
          text: 'Combien de chromosomes possède un humain ?',
          options: ['46', '48', '44'],
          correctOptionIndex: 0,
          domain: 'Sciences',
          explanation:
              'Les humains ont 23 paires de chromosomes, soit 46 au total',
          difficulty: 2,
        ),
        Question(
          id: 'sci11',
          text: 'Quel est le point d\'ébullition de l\'eau ?',
          options: ['110°C', '90°C', '100°C'],
          correctOptionIndex: 0,
          domain: 'Sciences',
          explanation: 'L\'eau bout à 100°C au niveau de la mer',
          difficulty: 1,
        ),
        Question(
          id: 'sci12',
          text: 'Quel est le plus grand mammifère marin ?',
          options: ['Orque', 'Baleine bleue', 'Requin baleine'],
          correctOptionIndex: 1,
          domain: 'Sciences',
          explanation:
              'La baleine bleue peut atteindre 30 mètres et 200 tonnes',
          difficulty: 1,
        ),
        Question(
          id: 'sci13',
          text: 'Quel est le métal le plus conducteur ?',
          options: ['Cuivre', 'Or', 'Argent'],
          correctOptionIndex: 2,
          domain: 'Sciences',
          explanation: 'L\'argent est le meilleur conducteur électrique',
          difficulty: 2,
        ),
        Question(
          id: 'sci14',
          text: 'Combien d\'os a un adulte humain ?',
          options: ['204', '206', '208'],
          correctOptionIndex: 1,
          domain: 'Sciences',
          explanation: 'Le corps humain adulte compte 206 os',
          difficulty: 2,
        ),
        Question(
          id: 'sci15',
          text: 'Quel est le plus petit os du corps humain ?',
          options: ['Marteau', 'Enclume', 'Étrier'],
          correctOptionIndex: 2,
          domain: 'Sciences',
          explanation:
              'L\'étrier, dans l\'oreille moyenne, mesure environ 3 mm',
          difficulty: 3,
        ),
        Question(
          id: 'sci16',
          text: 'Quel est l\'élément le plus abondant dans l\'univers ?',
          options: ['Hélium', 'Hydrogène', 'Oxygène'],
          correctOptionIndex: 1,
          domain: 'Sciences',
          explanation:
              'L\'hydrogène représente environ 75% de la matière baryonique',
          difficulty: 2,
        ),
        Question(
          id: 'sci17',
          text: 'Quelle est la planète la plus proche du Soleil ?',
          options: ['Vénus', 'Mars', 'Mercure'],
          correctOptionIndex: 2,
          domain: 'Sciences',
          explanation: 'Mercure est la planète la plus proche du Soleil',
          difficulty: 1,
        ),
        Question(
          id: 'sci18',
          text: 'Quel est le plus grand désert du monde ?',
          options: ['Sahara', 'Antarctique', 'Gobi'],
          correctOptionIndex: 1,
          domain: 'Sciences',
          explanation:
              'L\'Antarctique est le plus grand désert (froid) du monde',
          difficulty: 3,
        ),
        Question(
          id: 'sci19',
          text: 'Combien de dents a un adulte humain ?',
          options: ['30', '34', '32'],
          correctOptionIndex: 2,
          domain: 'Sciences',
          explanation: 'Un adulte a normalement 32 dents',
          difficulty: 1,
        ),
        Question(
          id: 'sci20',
          text: 'Quel est le plus long fleuve du monde ?',
          options: ['Nil', 'Amazone', 'Yangtsé'],
          correctOptionIndex: 0,
          domain: 'Sciences',
          explanation: 'Le Nil mesure environ 6650 km',
          difficulty: 1,
        ),
      ],

      'Histoire': [
        Question(
          id: 'hist1',
          text: 'En quelle année a eu lieu la Révolution française ?',
          options: ['1799', '1789', '1776'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation:
              'La Révolution française a commencé en 1789 avec la prise de la Bastille',
          difficulty: 1,
        ),
        Question(
          id: 'hist2',
          text: 'Qui a été le premier empereur des Français ?',
          options: ['Louis XIV', 'Charlemagne', 'Napoléon Bonaparte'],
          correctOptionIndex: 2,
          domain: 'Histoire',
          explanation: 'Napoléon Bonaparte s\'est proclamé empereur en 1804',
          difficulty: 1,
        ),
        Question(
          id: 'hist3',
          text: 'En quelle année a commencé la Première Guerre mondiale ?',
          options: ['1914', '1918', '1939'],
          correctOptionIndex: 0,
          domain: 'Histoire',
          explanation: 'La Première Guerre mondiale a débuté en 1914',
          difficulty: 1,
        ),
        Question(
          id: 'hist4',
          text: 'Qui a découvert l\'Amérique en 1492 ?',
          options: ['Vasco de Gama', 'Christophe Colomb', 'Magellan'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation: 'Christophe Colomb a atteint les Amériques en 1492',
          difficulty: 1,
        ),
        Question(
          id: 'hist5',
          text: 'Quelle civilisation a construit Machu Picchu ?',
          options: ['Maya', 'Aztèque', 'Inca'],
          correctOptionIndex: 2,
          domain: 'Histoire',
          explanation: 'Les Incas ont construit Machu Picchu au Pérou',
          difficulty: 2,
        ),
        Question(
          id: 'hist6',
          text: 'En quelle année l\'homme a-t-il marché sur la Lune ?',
          options: ['1972', '1969', '1965'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation: 'Neil Armstrong a marché sur la Lune le 20 juillet 1969',
          difficulty: 1,
        ),
        Question(
          id: 'hist7',
          text: 'Qui était le leader de l\'Égypte antique ?',
          options: ['Empereur', 'Pharaon', 'Roi'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation:
              'Les dirigeants de l\'Égypte antique étaient appelés pharaons',
          difficulty: 1,
        ),
        Question(
          id: 'hist8',
          text: 'Quelle guerre a opposé le Nord et le Sud aux États-Unis ?',
          options: [
            'Guerre d\'Indépendance',
            'Guerre de 1812',
            'Guerre de Sécession',
          ],
          correctOptionIndex: 2,
          domain: 'Histoire',
          explanation:
              'La guerre de Sécession (1861-1865) opposait les États du Nord et du Sud',
          difficulty: 2,
        ),
        Question(
          id: 'hist9',
          text: 'Qui a peint la Joconde ?',
          options: ['Léonard de Vinci', 'Michel-Ange', 'Raphaël'],
          correctOptionIndex: 0,
          domain: 'Histoire',
          explanation: 'Léonard de Vinci a peint la Joconde au XVIe siècle',
          difficulty: 1,
        ),
        Question(
          id: 'hist10',
          text: 'Quelle est l\'ancienne capitale de l\'Empire romain ?',
          options: ['Constantinople', 'Rome', 'Athènes'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation: 'Rome était la capitale de l\'Empire romain',
          difficulty: 1,
        ),
        Question(
          id: 'hist11',
          text: 'En quelle année le mur de Berlin est-il tombé ?',
          options: ['1987', '1991', '1989'],
          correctOptionIndex: 2,
          domain: 'Histoire',
          explanation: 'Le mur de Berlin est tombé le 9 novembre 1989',
          difficulty: 1,
        ),
        Question(
          id: 'hist12',
          text: 'Qui était le premier président des États-Unis ?',
          options: ['George Washington', 'Thomas Jefferson', 'Abraham Lincoln'],
          correctOptionIndex: 0,
          domain: 'Histoire',
          explanation:
              'George Washington a été le premier président (1789-1797)',
          difficulty: 1,
        ),
        Question(
          id: 'hist13',
          text: 'Quelle était la profession de Jeanne d\'Arc ?',
          options: ['Princesse', 'Bergère', 'Religieuse'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation:
              'Jeanne d\'Arc était une bergère avant de mener l\'armée française',
          difficulty: 2,
        ),
        Question(
          id: 'hist14',
          text: 'Quel empire était dirigé par Jules César ?',
          options: ['Grec', 'Romain', 'Perse'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation: 'Jules César était un dirigeant de l\'Empire romain',
          difficulty: 1,
        ),
        Question(
          id: 'hist15',
          text: 'En quelle année la tour Eiffel a-t-elle été inaugurée ?',
          options: ['1900', '1889', '1878'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation:
              'La tour Eiffel a été inaugurée en 1889 pour l\'Exposition universelle',
          difficulty: 1,
        ),
        Question(
          id: 'hist16',
          text: 'Qui a écrit "L\'Iliade" et "L\'Odyssée" ?',
          options: ['Homère', 'Virgile', 'Sophocle'],
          correctOptionIndex: 0,
          domain: 'Histoire',
          explanation:
              'Homère est l\'auteur présumé de ces deux épopées grecques',
          difficulty: 2,
        ),
        Question(
          id: 'hist17',
          text: 'Quelle reine d\'Égypte était célèbre pour sa beauté ?',
          options: ['Néfertiti', 'Hatchepsout', 'Cléopâtre'],
          correctOptionIndex: 2,
          domain: 'Histoire',
          explanation: 'Cléopâtre VII est la plus célèbre reine d\'Égypte',
          difficulty: 1,
        ),
        Question(
          id: 'hist18',
          text: 'Quel événement a déclenché la Première Guerre mondiale ?',
          options: [
            'Invasion de la Pologne',
            'Assassinat de François-Ferdinand',
            'Bataille de Verdun',
          ],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation:
              'L\'assassinat de l\'archiduc François-Ferdinand en 1914',
          difficulty: 2,
        ),
        Question(
          id: 'hist19',
          text: 'Qui était le pharaon de l\'Exode dans la Bible ?',
          options: ['Toutânkhamon', 'Ramsès II', 'Akhenaton'],
          correctOptionIndex: 1,
          domain: 'Histoire',
          explanation: 'Ramsès II est souvent associé à l\'Exode biblique',
          difficulty: 3,
        ),
        Question(
          id: 'hist20',
          text: 'Quelle civilisation a inventé l\'écriture cunéiforme ?',
          options: ['Sumérienne', 'Égyptienne', 'Chinoise'],
          correctOptionIndex: 0,
          domain: 'Histoire',
          explanation:
              'Les Sumériens ont inventé l\'écriture cunéiforme vers 3400 av. J.-C.',
          difficulty: 2,
        ),
      ],

      'Géographie': [
        Question(
          id: 'geo1',
          text: 'Quel est le plus grand océan du monde ?',
          options: ['Pacifique', 'Atlantique', 'Indien'],
          correctOptionIndex: 0, // Pacifique
          domain: 'Géographie',
          explanation:
              'L\'océan Pacifique est le plus grand, couvrant environ 165 millions km²',
          difficulty: 1,
        ),
        Question(
          id: 'geo2',
          text: 'Quelle est la capitale de la France ?',
          options: ['Lyon', 'Paris', 'Marseille'],
          correctOptionIndex: 1, // Paris
          domain: 'Géographie',
          explanation: 'Paris est la capitale de la France depuis le Xe siècle',
          difficulty: 1,
        ),
        Question(
          id: 'geo3',
          text: 'Quel est le plus grand pays du monde ?',
          options: ['Canada', 'Chine', 'Russie'],
          correctOptionIndex: 2, // Russie
          domain: 'Géographie',
          explanation:
              'La Russie est le plus grand pays avec 17,1 millions km²',
          difficulty: 1,
        ),
        Question(
          id: 'geo4',
          text: 'Quel est le plus petit pays du monde ?',
          options: ['Monaco', 'Vatican', 'Saint-Marin'],
          correctOptionIndex: 1, // Vatican
          domain: 'Géographie',
          explanation: 'Le Vatican est le plus petit pays avec 0,44 km²',
          difficulty: 2,
        ),
        Question(
          id: 'geo5',
          text: 'Quelle montagne est la plus haute du monde ?',
          options: ['K2', 'Everest', 'Kangchenjunga'],
          correctOptionIndex: 1, // Everest
          domain: 'Géographie',
          explanation: 'L\'Everest culmine à 8848 mètres',
          difficulty: 1,
        ),
        Question(
          id: 'geo6',
          text: 'Quel désert est le plus grand du monde ?',
          options: ['Gobi', 'Sahara', 'Kalahari'],
          correctOptionIndex: 1, // Sahara
          domain: 'Géographie',
          explanation:
              'Le Sahara est le plus grand désert chaud avec 9,2 millions km²',
          difficulty: 1,
        ),
        Question(
          id: 'geo7',
          text: 'Quelle est la capitale de l\'Italie ?',
          options: ['Milan', 'Rome', 'Naples'],
          correctOptionIndex: 1, // Rome
          domain: 'Géographie',
          explanation: 'Rome est la capitale de l\'Italie',
          difficulty: 1,
        ),
        Question(
          id: 'geo8',
          text: 'Quel fleuve traverse Paris ?',
          options: ['Loire', 'Rhône', 'Seine'],
          correctOptionIndex: 2, // Seine
          domain: 'Géographie',
          explanation: 'La Seine traverse Paris sur environ 13 km',
          difficulty: 1,
        ),
        Question(
          id: 'geo9',
          text: 'Quel est le pays le plus peuplé du monde ?',
          options: ['Chine', 'Inde', 'États-Unis'],
          correctOptionIndex: 1, // Inde
          domain: 'Géographie',
          explanation:
              'L\'Inde est le pays le plus peuplé avec plus de 1,4 milliard d\'habitants',
          difficulty: 1,
        ),
        Question(
          id: 'geo10',
          text: 'Quelle est la capitale du Japon ?',
          options: ['Osaka', 'Tokyo', 'Kyoto'],
          correctOptionIndex: 1, // Tokyo
          domain: 'Géographie',
          explanation: 'Tokyo est la capitale du Japon',
          difficulty: 1,
        ),
        Question(
          id: 'geo11',
          text: 'Quel est le plus long fleuve d\'Europe ?',
          options: ['Danube', 'Rhin', 'Volga'],
          correctOptionIndex: 2, // Volga
          domain: 'Géographie',
          explanation: 'La Volga mesure 3531 km',
          difficulty: 2,
        ),
        Question(
          id: 'geo12',
          text: 'Quelle est la capitale de l\'Espagne ?',
          options: ['Barcelone', 'Madrid', 'Valence'],
          correctOptionIndex: 1, // Madrid
          domain: 'Géographie',
          explanation: 'Madrid est la capitale de l\'Espagne',
          difficulty: 1,
        ),
        Question(
          id: 'geo13',
          text: 'Quel pays a la plus grande superficie d\'Afrique ?',
          options: ['RDC', 'Soudan', 'Algérie'],
          correctOptionIndex: 2, // Algérie
          domain: 'Géographie',
          explanation:
              'L\'Algérie est le plus grand pays d\'Afrique avec 2,38 millions km²',
          difficulty: 2,
        ),
        Question(
          id: 'geo14',
          text: 'Quelle est la capitale du Canada ?',
          options: ['Toronto', 'Ottawa', 'Vancouver'],
          correctOptionIndex: 1, // Ottawa
          domain: 'Géographie',
          explanation: 'Ottawa est la capitale du Canada',
          difficulty: 2,
        ),
        Question(
          id: 'geo15',
          text: 'Quel détroit sépare l\'Europe de l\'Afrique ?',
          options: ['Bosphore', 'Dardanelles', 'Gibraltar'],
          correctOptionIndex: 2, // Gibraltar
          domain: 'Géographie',
          explanation: 'Le détroit de Gibraltar sépare l\'Espagne du Maroc',
          difficulty: 2,
        ),
        Question(
          id: 'geo16',
          text: 'Quelle est la plus grande île du monde ?',
          options: ['Nouvelle-Guinée', 'Bornéo', 'Groenland'],
          correctOptionIndex: 2, // Groenland
          domain: 'Géographie',
          explanation:
              'Le Groenland est la plus grande île avec 2,16 millions km²',
          difficulty: 1,
        ),
        Question(
          id: 'geo17',
          text: 'Quel pays est traversé par l\'équateur ?',
          options: ['Inde', 'Australie', 'Brésil'],
          correctOptionIndex: 2, // Brésil
          domain: 'Géographie',
          explanation:
              'L\'équateur traverse le Brésil, l\'Équateur, la Colombie, etc.',
          difficulty: 2,
        ),
        Question(
          id: 'geo18',
          text: 'Quelle est la capitale de l\'Allemagne ?',
          options: ['Munich', 'Berlin', 'Hambourg'],
          correctOptionIndex: 1, // Berlin
          domain: 'Géographie',
          explanation: 'Berlin est la capitale de l\'Allemagne',
          difficulty: 1,
        ),
        Question(
          id: 'geo19',
          text: 'Quel océan borde la côte ouest des États-Unis ?',
          options: ['Atlantique', 'Arctique', 'Pacifique'],
          correctOptionIndex: 2, // Pacifique
          domain: 'Géographie',
          explanation: 'L\'océan Pacifique borde la côte ouest américaine',
          difficulty: 1,
        ),
        Question(
          id: 'geo20',
          text: 'Quel est le point le plus bas de la Terre ?',
          options: ['Lac Assal', 'Dépression de Qattara', 'Mer Morte'],
          correctOptionIndex: 2, // Mer Morte
          domain: 'Géographie',
          explanation: 'La mer Morte est à -430 m sous le niveau de la mer',
          difficulty: 2,
        ),
      ],

      'Littérature': [
        Question(
          id: 'lit1',
          text: 'Qui a écrit "Les Misérables" ?',
          options: ['Émile Zola', 'Victor Hugo', 'Gustave Flaubert'],
          correctOptionIndex: 1, // Victor Hugo
          domain: 'Littérature',
          explanation: 'Victor Hugo a publié Les Misérables en 1862',
          difficulty: 1,
        ),
        Question(
          id: 'lit2',
          text: 'Quel est le premier livre de la saga Harry Potter ?',
          options: [
            'Harry Potter et la Chambre des secrets',
            'Harry Potter à l\'école des sorciers',
            'Harry Potter et le Prisonnier d\'Azkaban',
          ],
          correctOptionIndex: 1, // Harry Potter à l'école des sorciers
          domain: 'Littérature',
          explanation:
              'Le premier livre est "Harry Potter à l\'école des sorciers" (1997)',
          difficulty: 1,
        ),
        Question(
          id: 'lit3',
          text: 'Qui a écrit "Le Petit Prince" ?',
          options: [
            'Albert Camus',
            'Antoine de Saint-Exupéry',
            'Jean-Paul Sartre',
          ],
          correctOptionIndex: 1, // Antoine de Saint-Exupéry
          domain: 'Littérature',
          explanation: 'Saint-Exupéry a écrit Le Petit Prince en 1943',
          difficulty: 1,
        ),
        Question(
          id: 'lit4',
          text:
              'Quel est le nom du célèbre détective créé par Agatha Christie ?',
          options: ['Sherlock Holmes', 'Hercule Poirot', 'Philip Marlowe'],
          correctOptionIndex: 1, // Hercule Poirot
          domain: 'Littérature',
          explanation:
              'Hercule Poirot est le détective belge d\'Agatha Christie',
          difficulty: 1,
        ),
        Question(
          id: 'lit5',
          text: 'Qui a écrit "1984" ?',
          options: ['Aldous Huxley', 'George Orwell', 'Ray Bradbury'],
          correctOptionIndex: 1, // George Orwell
          domain: 'Littérature',
          explanation: 'George Orwell a publié 1984 en 1949',
          difficulty: 1,
        ),
        Question(
          id: 'lit6',
          text: 'Quel est le premier roman de la littérature française ?',
          options: [
            'Le Roman de Renart',
            'Tristan et Iseult',
            'La Chanson de Roland',
          ],
          correctOptionIndex: 2, // La Chanson de Roland
          domain: 'Littérature',
          explanation:
              'La Chanson de Roland (XIe siècle) est considérée comme le premier roman',
          difficulty: 2,
        ),
        Question(
          id: 'lit7',
          text: 'Qui a écrit "Le Comte de Monte-Cristo" ?',
          options: ['Victor Hugo', 'Alexandre Dumas', 'Honoré de Balzac'],
          correctOptionIndex: 1, // Alexandre Dumas
          domain: 'Littérature',
          explanation: 'Alexandre Dumas a publié ce roman en 1844',
          difficulty: 1,
        ),
        Question(
          id: 'lit8',
          text: 'Quel est le nom du personnage principal de "Moby Dick" ?',
          options: ['Ishmaël', 'Achab', 'Queequeg'],
          correctOptionIndex: 1, // Achab
          domain: 'Littérature',
          explanation: 'Le capitaine Achab est le personnage principal',
          difficulty: 2,
        ),
        Question(
          id: 'lit9',
          text: 'Qui a écrit "L\'Étranger" ?',
          options: ['Jean-Paul Sartre', 'Albert Camus', 'Franz Kafka'],
          correctOptionIndex: 1, // Albert Camus
          domain: 'Littérature',
          explanation: 'Camus a publié L\'Étranger en 1942',
          difficulty: 2,
        ),
        Question(
          id: 'lit10',
          text: 'Quel poète a écrit "Les Fleurs du mal" ?',
          options: ['Arthur Rimbaud', 'Paul Verlaine', 'Charles Baudelaire'],
          correctOptionIndex: 2, // Charles Baudelaire
          domain: 'Littérature',
          explanation: 'Baudelaire a publié ce recueil en 1857',
          difficulty: 2,
        ),
        Question(
          id: 'lit11',
          text: 'Qui a écrit "La Divine Comédie" ?',
          options: ['Pétrarque', 'Dante Alighieri', 'Boccace'],
          correctOptionIndex: 1, // Dante Alighieri
          domain: 'Littérature',
          explanation: 'Dante a écrit cette œuvre majeure du XIVe siècle',
          difficulty: 2,
        ),
        Question(
          id: 'lit12',
          text: 'Quel est le titre du premier roman de Marcel Proust ?',
          options: [
            'À l\'ombre des jeunes filles en fleurs',
            'Le Temps retrouvé',
            'Du côté de chez Swann',
          ],
          correctOptionIndex: 2, // Du côté de chez Swann
          domain: 'Littérature',
          explanation:
              '"Du côté de chez Swann" est le premier tome de "À la recherche du temps perdu"',
          difficulty: 3,
        ),
        Question(
          id: 'lit13',
          text: 'Qui a écrit "Cent ans de solitude" ?',
          options: [
            'Mario Vargas Llosa',
            'Jorge Luis Borges',
            'Gabriel García Márquez',
          ],
          correctOptionIndex: 2, // Gabriel García Márquez
          domain: 'Littérature',
          explanation: 'García Márquez a publié ce chef-d\'œuvre en 1967',
          difficulty: 2,
        ),
        Question(
          id: 'lit14',
          text: 'Quel dramaturge a écrit "Hamlet" ?',
          options: ['Molière', 'William Shakespeare', 'Sophocle'],
          correctOptionIndex: 1, // William Shakespeare
          domain: 'Littérature',
          explanation: 'Shakespeare a écrit Hamlet vers 1600',
          difficulty: 1,
        ),
        Question(
          id: 'lit15',
          text: 'Qui a écrit "Le Rouge et le Noir" ?',
          options: ['Balzac', 'Stendhal', 'Flaubert'],
          correctOptionIndex: 1, // Stendhal
          domain: 'Littérature',
          explanation: 'Stendhal a publié ce roman en 1830',
          difficulty: 2,
        ),
        Question(
          id: 'lit16',
          text: 'Quel est le personnage principal de "Don Quichotte" ?',
          options: ['Sancho Panza', 'Alonso Quichano', 'Dulcinée'],
          correctOptionIndex: 1, // Alonso Quichano
          domain: 'Littérature',
          explanation: 'Alonso Quichano est le vrai nom de Don Quichotte',
          difficulty: 2,
        ),
        Question(
          id: 'lit17',
          text: 'Qui a écrit "Les Trois Mousquetaires" ?',
          options: ['Victor Hugo', 'Théophile Gautier', 'Alexandre Dumas'],
          correctOptionIndex: 2, // Alexandre Dumas
          domain: 'Littérature',
          explanation: 'Dumas a publié ce roman en 1844',
          difficulty: 1,
        ),
        Question(
          id: 'lit18',
          text: 'Quelle écrivaine a créé le personnage de Miss Marple ?',
          options: ['Patricia Highsmith', 'Agatha Christie', 'Ruth Rendell'],
          correctOptionIndex: 1, // Agatha Christie
          domain: 'Littérature',
          explanation: 'Agatha Christie a créé Miss Marple en 1930',
          difficulty: 2,
        ),
        Question(
          id: 'lit19',
          text: 'Qui a écrit "Le Vieil Homme et la Mer" ?',
          options: ['John Steinbeck', 'Ernest Hemingway', 'William Faulkner'],
          correctOptionIndex: 1, // Ernest Hemingway
          domain: 'Littérature',
          explanation: 'Hemingway a publié ce roman en 1952',
          difficulty: 2,
        ),
        Question(
          id: 'lit20',
          text: 'Quel est le premier vers de l\'Iliade ?',
          options: [
            'Je chante cet homme, Muse',
            'Au commencement était le Verbe',
            'Chante, déesse, la colère d\'Achille',
          ],
          correctOptionIndex: 2, // Chante, déesse, la colère d'Achille
          domain: 'Littérature',
          explanation:
              'L\'Iliade commence par "Chante, déesse, la colère d\'Achille"',
          difficulty: 3,
        ),
      ],

      'Culture générale': [
        Question(
          id: 'cult1',
          text: 'Combien de joueurs dans une équipe de football ?',
          options: ['10', '11', '12'],
          correctOptionIndex: 1, // 11
          domain: 'Culture générale',
          explanation:
              'Une équipe de football compte 11 joueurs sur le terrain',
          difficulty: 1,
        ),
        Question(
          id: 'cult2',
          text: 'Quelle est la monnaie utilisée au Japon ?',
          options: ['Won', 'Yuan', 'Yen'],
          correctOptionIndex: 2, // Yen
          domain: 'Culture générale',
          explanation: 'Le Yen est la monnaie officielle du Japon',
          difficulty: 1,
        ),
        Question(
          id: 'cult3',
          text: 'Qui a peint la Joconde ?',
          options: ['Michel-Ange', 'Léonard de Vinci', 'Raphaël'],
          correctOptionIndex: 1, // Léonard de Vinci
          domain: 'Culture générale',
          explanation: 'Léonard de Vinci a peint la Joconde entre 1503 et 1506',
          difficulty: 1,
        ),
        Question(
          id: 'cult4',
          text: 'Quel est le plus grand océan du monde ?',
          options: ['Atlantique', 'Pacifique', 'Indien'],
          correctOptionIndex: 1, // Pacifique
          domain: 'Culture générale',
          explanation: 'L\'océan Pacifique couvre 165 millions km²',
          difficulty: 1,
        ),
        Question(
          id: 'cult5',
          text: 'Combien de couleurs dans un arc-en-ciel ?',
          options: ['6', '7', '8'],
          correctOptionIndex: 1, // 7
          domain: 'Culture générale',
          explanation:
              'L\'arc-en-ciel a 7 couleurs : rouge, orange, jaune, vert, bleu, indigo, violet',
          difficulty: 1,
        ),
        Question(
          id: 'cult6',
          text: 'Quel est le symbole chimique de l\'or ?',
          options: ['Ag', 'Au', 'Fe'],
          correctOptionIndex: 1, // Au
          domain: 'Culture générale',
          explanation: 'Au vient du latin "aurum"',
          difficulty: 2,
        ),
        Question(
          id: 'cult7',
          text:
              'En quelle année a eu lieu la première Coupe du monde de football ?',
          options: ['1934', '1930', '1938'],
          correctOptionIndex: 1, // 1930
          domain: 'Culture générale',
          explanation:
              'La première Coupe du monde a eu lieu en Uruguay en 1930',
          difficulty: 2,
        ),
        Question(
          id: 'cult8',
          text: 'Qui a écrit "Roméo et Juliette" ?',
          options: ['Molière', 'Victor Hugo', 'Shakespeare'],
          correctOptionIndex: 2, // Shakespeare
          domain: 'Culture générale',
          explanation: 'Shakespeare a écrit cette tragédie vers 1595',
          difficulty: 1,
        ),
        Question(
          id: 'cult9',
          text: 'Quel est le plus long fleuve du monde ?',
          options: ['Amazone', 'Nil', 'Mississippi'],
          correctOptionIndex: 1, // Nil
          domain: 'Culture générale',
          explanation: 'Le Nil mesure environ 6650 km',
          difficulty: 1,
        ),
        Question(
          id: 'cult10',
          text: 'Combien d\'os a le corps humain adulte ?',
          options: ['208', '206', '204'],
          correctOptionIndex: 1, // 206
          domain: 'Culture générale',
          explanation: 'Le corps humain adulte compte 206 os',
          difficulty: 2,
        ),
        Question(
          id: 'cult11',
          text: 'Quel est le pays le plus peuplé d\'Afrique ?',
          options: ['Éthiopie', 'Nigeria', 'Égypte'],
          correctOptionIndex: 1, // Nigeria
          domain: 'Culture générale',
          explanation: 'Le Nigeria a plus de 200 millions d\'habitants',
          difficulty: 2,
        ),
        Question(
          id: 'cult12',
          text: 'Qui a inventé le téléphone ?',
          options: ['Thomas Edison', 'Alexander Graham Bell', 'Nikola Tesla'],
          correctOptionIndex: 1, // Alexander Graham Bell
          domain: 'Culture générale',
          explanation: 'Bell a inventé le téléphone en 1876',
          difficulty: 2,
        ),
        Question(
          id: 'cult13',
          text: 'Quelle est la capitale de l\'Australie ?',
          options: ['Sydney', 'Canberra', 'Melbourne'],
          correctOptionIndex: 1, // Canberra
          domain: 'Culture générale',
          explanation: 'Canberra est la capitale depuis 1913',
          difficulty: 2,
        ),
        Question(
          id: 'cult14',
          text: 'Quel est le plus haut sommet d\'Europe ?',
          options: ['Mont Blanc', 'Matterhorn', 'Elbrouz'],
          correctOptionIndex: 2, // Elbrouz
          domain: 'Culture générale',
          explanation: 'L\'Elbrouz (5642 m) dans le Caucase est le plus haut',
          difficulty: 3,
        ),
        Question(
          id: 'cult15',
          text: 'Combien de pays dans l\'Union européenne ?',
          options: ['28', '27', '26'],
          correctOptionIndex: 1, // 27
          domain: 'Culture générale',
          explanation: 'L\'UE compte 27 membres depuis le Brexit',
          difficulty: 2,
        ),
        Question(
          id: 'cult16',
          text: 'Qui a écrit "Le Petit Prince" ?',
          options: ['Camus', 'Sartre', 'Saint-Exupéry'],
          correctOptionIndex: 2, // Saint-Exupéry
          domain: 'Culture générale',
          explanation: 'Antoine de Saint-Exupéry a écrit ce conte en 1943',
          difficulty: 1,
        ),
        Question(
          id: 'cult17',
          text: 'Quelle est la vitesse du son dans l\'air ?',
          options: ['300 m/s', '340 m/s', '380 m/s'],
          correctOptionIndex: 1, // 340 m/s
          domain: 'Culture générale',
          explanation: 'Le son se propage à environ 340 m/s dans l\'air',
          difficulty: 2,
        ),
        Question(
          id: 'cult18',
          text: 'Quel est le plus grand désert du monde ?',
          options: ['Sahara', 'Gobi', 'Antarctique'],
          correctOptionIndex: 2, // Antarctique
          domain: 'Culture générale',
          explanation: 'L\'Antarctique est le plus grand désert (froid)',
          difficulty: 3,
        ),
        Question(
          id: 'cult19',
          text: 'Combien de cordes a une guitare classique ?',
          options: ['7', '6', '5'],
          correctOptionIndex: 1, // 6
          domain: 'Culture générale',
          explanation: 'La guitare classique a 6 cordes',
          difficulty: 1,
        ),
        Question(
          id: 'cult20',
          text: 'Qui a peint "La Nuit étoilée" ?',
          options: ['Monet', 'Van Gogh', 'Cézanne'],
          correctOptionIndex: 1, // Van Gogh
          domain: 'Culture générale',
          explanation: 'Van Gogh a peint ce chef-d\'œuvre en 1889',
          difficulty: 2,
        ),
      ],
    };
  }

  // Obtenir des questions aléatoires pour un domaine
  static List<Question> getRandomQuestions(String domain, int count) {
    List<Question> allQuestions = getQuestionsByDomain()[domain] ?? [];
    if (allQuestions.isEmpty) return [];
    allQuestions.shuffle();
    int actualCount = count > allQuestions.length ? allQuestions.length : count;
    return allQuestions.take(actualCount).toList();
  }

  // Obtenir le nombre maximum de questions disponibles pour un domaine
  static int getMaxQuestionsForDomain(String domain) {
    return getQuestionsByDomain()[domain]?.length ?? 0;
  }
}

class GameData {
  final int id;
  final String title;
  final String description;
  final String releaseDate;
  final String studio;

  GameData({
    required this.id,
    required this.title,
    required this.description,
    required this.releaseDate,
    required this.studio,
  });
}

final List<GameData> gameList = [
  GameData(
    id: 0,
    title: 'Elden Ring: Shadow of the Erdtree',
    description: 'A massive expansion to the critically acclaimed Elden Ring, Shadow of the Erdtree takes players into the Land of Shadow — a brand new open world filled with brutal enemies, intricate dungeons, and lore that deepens the Erdtree`s mysteries. Expect the same punishing yet rewarding gameplay that made the base game legendary.',
    releaseDate: 'June 20, 2024',
    studio: 'FromSoftware/BANDAI NAMCO Entertainment',
  ),
  GameData(
    id: 1,
    title: 'Black Myth: Wukong',
    description: 'An action RPG rooted in Chinese mythology, Black Myth: Wukong puts players in the role of the Destined One, following the journey of Sun Wukong from Journey to the West. With breathtaking visuals and fast-paced combat featuring shape-shifting abilities, this game quickly became one of the most talked-about releases of 2024.',
    releaseDate: 'August 19, 2024',
    studio: 'Game Science',
  ),
  GameData(
    id: 2,
    title: 'Tekken 8',
    description: 'The latest entry in the legendary fighting game franchise, Tekken 8 delivers fast, aggressive combat with a brand new Heat System that adds depth to every battle. Featuring a cinematic story mode continuing the Mishima family saga and a robust roster of fighters, it`s a must-play for both veterans and newcomers.',
    releaseDate: 'January 25, 2024',
    studio: 'Bandai Namco Entertainment',
  ),
  GameData(
    id: 3,
    title: 'Silent Hill 2 Remake',
    description: 'A faithful yet modernized reimagining of one of the most iconic survival horror games ever made. Players once again step into the fog-covered streets of Silent Hill as James Sunderland, haunted by grief and terrifying manifestations of his subconscious. Updated graphics and gameplay breathe new life into this psychological horror classic.',
    releaseDate: 'October 8, 2024',
    studio: 'Bloober Team / Konami',
  ),
  GameData(
    id: 4,
    title: 'Metaphor: ReFantazio',
    description: 'From the creators of the Persona series, Metaphor: ReFantazio is a fantasy JRPG set in a kingdom thrown into chaos after its king is murdered. Players embark on a political journey to claim the throne, with a rich turn-based combat system, stunning art direction, and deep storytelling that Atlus fans have come to expect.',
    releaseDate: 'October 11, 2024',
    studio: 'Atlus / SEGA',
  ),
];
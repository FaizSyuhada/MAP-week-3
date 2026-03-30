import 'package:flutter/material.dart';
import '../models/fighter.dart';

// Icon pool for placeholder icons, cycled by fighter index
const List<IconData> _kIconPool = [
  Icons.star,
  Icons.bolt,
  Icons.shield,
  Icons.whatshot,
  Icons.pets,
  Icons.sports_martial_arts,
  Icons.music_note,
  Icons.auto_awesome,
  Icons.flare,
  Icons.psychology,
  Icons.diamond,
  Icons.local_fire_department,
  Icons.air,
  Icons.water_drop,
  Icons.eco,
];

// Pre-computed hue-distributed colors (hue = index * 4.6 % 360, sat 65%, light 42%)
// Generated as: HSLColor.fromAHSL(1.0, (i*4.6)%360, 0.65, 0.42).toColor()
const List<int> _kColors = [
  0xFF1A6BB5, // 0  Mario
  0xFF8B1AB5, // 1  Donkey Kong
  0xFFB51A1A, // 2  Link
  0xFFB56C1A, // 3  Samus
  0xFF6CB51A, // 4  Dark Samus
  0xFF1AB56C, // 5  Yoshi
  0xFF1A6CB5, // 6  Kirby
  0xFF6C1AB5, // 7  Fox
  0xFFB51A6C, // 8  Pikachu
  0xFFB5911A, // 9  Luigi
  0xFF1AB591, // 10 Ness
  0xFF1A91B5, // 11 Captain Falcon
  0xFF911AB5, // 12 Jigglypuff
  0xFFB51A91, // 13 Peach
  0xFFB53D1A, // 14 Daisy
  0xFF3DB51A, // 15 Bowser
  0xFF1AB53D, // 16 Ice Climbers
  0xFF1A3DB5, // 17 Sheik
  0xFF3D1AB5, // 18 Zelda
  0xFFB5B51A, // 19 Dr. Mario
  0xFF1AB5B5, // 20 Pichu
  0xFFB51AB5, // 21 Falco
  0xFF5A1AB5, // 22 Marth
  0xFFB55A1A, // 23 Lucina
  0xFF1AB55A, // 24 Young Link
  0xFF1A5AB5, // 25 Ganondorf
  0xFF5AB51A, // 26 Mewtwo
  0xFFB5785A, // 27 Roy
  0xFF5AB578, // 28 Chrom
  0xFF785AB5, // 29 Mr. Game & Watch
  0xFFB5785A, // 30 Meta Knight
  0xFF78B55A, // 31 Pit
  0xFF5A78B5, // 32 Dark Pit
  0xFFB55A78, // 33 Zero Suit Samus
  0xFF1A8AB5, // 34 Wario
  0xFF8AB51A, // 35 Snake
  0xFFB51A8A, // 36 Ike
  0xFF1AB58A, // 37 Pokemon Trainer
  0xFF8A1AB5, // 38 Diddy Kong
  0xFFB58A1A, // 39 Lucas
  0xFF1A4FB5, // 40 Sonic
  0xFF4FB51A, // 41 King Dedede
  0xFFB51A4F, // 42 Olimar
  0xFF1AB54F, // 43 Lucario
  0xFF4F1AB5, // 44 R.O.B.
  0xFFB54F1A, // 45 Toon Link
  0xFF9AB51A, // 46 Wolf
  0xFF1AB59A, // 47 Villager
  0xFF1A9AB5, // 48 Mega Man
  0xFF9A1AB5, // 49 Wii Fit Trainer
  0xFFB59A1A, // 50 Rosalina & Luma
  0xFF1AB5C2, // 51 Little Mac
  0xFFB51AC2, // 52 Greninja
  0xFFC21AB5, // 53 Palutena
  0xFFB5C21A, // 54 Pac-Man
  0xFF1AC2B5, // 55 Robin
  0xFFC2B51A, // 56 Shulk
  0xFF1AB5E0, // 57 Bowser Jr.
  0xFFB51AE0, // 58 Duck Hunt Duo
  0xFFE01AB5, // 59 Ryu
  0xFFB5E01A, // 60 Ken
  0xFF1AE0B5, // 61 Cloud
  0xFFE0B51A, // 62 Corrin
  0xFF1A1AB5, // 63 Bayonetta
  0xFFB51A1A, // 64 Inkling
  0xFF8B4513, // 65 Ridley
  0xFF4169E1, // 66 Simon
  0xFFDC143C, // 67 Richter
  0xFF228B22, // 68 King K. Rool
  0xFF8B6914, // 69 Isabelle
  0xFF8B0000, // 70 Incineroar
  0xFF2E8B57, // 71 Piranha Plant
  0xFF4B0082, // 72 Joker
  0xFFD2691E, // 73 Banjo & Kazooie
];

const List<Fighter> kFighters = [
  // Row 1
  Fighter(index: 0,  name: 'Mario',           slug: 'mario',              colorValue: 0xFF1A6BB5, icon: Icons.star),
  Fighter(index: 1,  name: 'Donkey Kong',      slug: 'donkey_kong',        colorValue: 0xFF8B1AB5, icon: Icons.pets),
  Fighter(index: 2,  name: 'Link',             slug: 'link',               colorValue: 0xFFB51A1A, icon: Icons.shield),
  Fighter(index: 3,  name: 'Samus',            slug: 'samus',              colorValue: 0xFFB56C1A, icon: Icons.bolt),
  Fighter(index: 4,  name: 'Dark Samus',       slug: 'dark_samus',         colorValue: 0xFF6CB51A, icon: Icons.bolt),
  Fighter(index: 5,  name: 'Yoshi',            slug: 'yoshi',              colorValue: 0xFF1AB56C, icon: Icons.eco),
  Fighter(index: 6,  name: 'Kirby',            slug: 'kirby',              colorValue: 0xFF1A6CB5, icon: Icons.star),
  Fighter(index: 7,  name: 'Fox',              slug: 'fox',                colorValue: 0xFF6C1AB5, icon: Icons.air),
  Fighter(index: 8,  name: 'Pikachu',          slug: 'pikachu',            colorValue: 0xFFB51A6C, icon: Icons.bolt),
  Fighter(index: 9,  name: 'Luigi',            slug: 'luigi',              colorValue: 0xFFB5911A, icon: Icons.local_fire_department),
  Fighter(index: 10, name: 'Ness',             slug: 'ness',               colorValue: 0xFF1AB591, icon: Icons.psychology),
  Fighter(index: 11, name: 'Captain Falcon',   slug: 'captain_falcon',     colorValue: 0xFF1A91B5, icon: Icons.sports_martial_arts),
  Fighter(index: 12, name: 'Jigglypuff',       slug: 'jigglypuff',         colorValue: 0xFF911AB5, icon: Icons.music_note),
  // Row 2
  Fighter(index: 13, name: 'Peach',            slug: 'peach',              colorValue: 0xFFB51A91, icon: Icons.auto_awesome),
  Fighter(index: 14, name: 'Daisy',            slug: 'daisy',              colorValue: 0xFFB53D1A, icon: Icons.eco),
  Fighter(index: 15, name: 'Bowser',           slug: 'bowser',             colorValue: 0xFF3DB51A, icon: Icons.whatshot),
  Fighter(index: 16, name: 'Ice Climbers',     slug: 'ice_climber',        colorValue: 0xFF1AB53D, icon: Icons.air),
  Fighter(index: 17, name: 'Sheik',            slug: 'sheik',              colorValue: 0xFF1A3DB5, icon: Icons.flare),
  Fighter(index: 18, name: 'Zelda',            slug: 'zelda',              colorValue: 0xFF3D1AB5, icon: Icons.diamond),
  Fighter(index: 19, name: 'Dr. Mario',        slug: 'dr_mario',           colorValue: 0xFFB5B51A, icon: Icons.star),
  Fighter(index: 20, name: 'Pichu',            slug: 'pichu',              colorValue: 0xFF1AB5B5, icon: Icons.bolt),
  Fighter(index: 21, name: 'Falco',            slug: 'falco',              colorValue: 0xFFB51AB5, icon: Icons.air),
  Fighter(index: 22, name: 'Marth',            slug: 'marth',              colorValue: 0xFF5A1AB5, icon: Icons.shield),
  Fighter(index: 23, name: 'Lucina',           slug: 'lucina',             colorValue: 0xFFB55A1A, icon: Icons.shield),
  Fighter(index: 24, name: 'Young Link',       slug: 'young_link',         colorValue: 0xFF1AB55A, icon: Icons.shield),
  Fighter(index: 25, name: 'Ganondorf',        slug: 'ganondorf',          colorValue: 0xFF1A5AB5, icon: Icons.psychology),
  // Row 3
  Fighter(index: 26, name: 'Mewtwo',           slug: 'mewtwo',             colorValue: 0xFF5AB51A, icon: Icons.psychology),
  Fighter(index: 27, name: 'Roy',              slug: 'roy',                colorValue: 0xFFB5783A, icon: Icons.local_fire_department),
  Fighter(index: 28, name: 'Chrom',            slug: 'chrom',              colorValue: 0xFF5AB578, icon: Icons.shield),
  Fighter(index: 29, name: 'Mr. Game\n& Watch',slug: 'mr_game_and_watch',  colorValue: 0xFF333333, icon: Icons.star),
  Fighter(index: 30, name: 'Meta Knight',      slug: 'meta_knight',        colorValue: 0xFF785AB5, icon: Icons.air),
  Fighter(index: 31, name: 'Pit',              slug: 'pit',                colorValue: 0xFF78B55A, icon: Icons.auto_awesome),
  Fighter(index: 32, name: 'Dark Pit',         slug: 'dark_pit',           colorValue: 0xFF5A78B5, icon: Icons.auto_awesome),
  Fighter(index: 33, name: 'Zero Suit\nSamus', slug: 'zero_suit_samus',    colorValue: 0xFFB55A78, icon: Icons.bolt),
  Fighter(index: 34, name: 'Wario',            slug: 'wario',              colorValue: 0xFF1A8AB5, icon: Icons.whatshot),
  Fighter(index: 35, name: 'Snake',            slug: 'snake',              colorValue: 0xFF8AB51A, icon: Icons.flare),
  Fighter(index: 36, name: 'Ike',              slug: 'ike',                colorValue: 0xFFB51A8A, icon: Icons.local_fire_department),
  Fighter(index: 37, name: 'Pokémon\nTrainer', slug: 'pokemon_trainer',    colorValue: 0xFF1AB58A, icon: Icons.catching_pokemon),
  Fighter(index: 38, name: 'Diddy Kong',       slug: 'diddy_kong',         colorValue: 0xFF8A1AB5, icon: Icons.pets),
  // Row 4
  Fighter(index: 39, name: 'Lucas',            slug: 'lucas',              colorValue: 0xFFB58A1A, icon: Icons.psychology),
  Fighter(index: 40, name: 'Sonic',            slug: 'sonic',              colorValue: 0xFF1A4FB5, icon: Icons.air),
  Fighter(index: 41, name: 'King Dedede',      slug: 'king_dedede',        colorValue: 0xFF4FB51A, icon: Icons.music_note),
  Fighter(index: 42, name: 'Olimar',           slug: 'pikmin_and_olimar',  colorValue: 0xFFB51A4F, icon: Icons.eco),
  Fighter(index: 43, name: 'Lucario',          slug: 'lucario',            colorValue: 0xFF1AB54F, icon: Icons.catching_pokemon),
  Fighter(index: 44, name: 'R.O.B.',           slug: 'robot',              colorValue: 0xFF4F1AB5, icon: Icons.psychology),
  Fighter(index: 45, name: 'Toon Link',        slug: 'toon_link',          colorValue: 0xFFB54F1A, icon: Icons.shield),
  Fighter(index: 46, name: 'Wolf',             slug: 'wolf',               colorValue: 0xFF9AB51A, icon: Icons.pets),
  Fighter(index: 47, name: 'Villager',         slug: 'murabito',           colorValue: 0xFF1AB59A, icon: Icons.eco),
  Fighter(index: 48, name: 'Mega Man',         slug: 'rockman',            colorValue: 0xFF1A9AB5, icon: Icons.bolt),
  Fighter(index: 49, name: 'Wii Fit\nTrainer', slug: 'wii_fit_trainer',    colorValue: 0xFF9A1AB5, icon: Icons.sports_martial_arts),
  Fighter(index: 50, name: 'Rosalina\n& Luma', slug: 'rosalina_and_luma',  colorValue: 0xFFB59A1A, icon: Icons.star),
  Fighter(index: 51, name: 'Little Mac',       slug: 'little_mac',         colorValue: 0xFF1AB5C2, icon: Icons.sports_martial_arts),
  // Row 5
  Fighter(index: 52, name: 'Greninja',         slug: 'gekkouga',           colorValue: 0xFFB51AC2, icon: Icons.water_drop),
  Fighter(index: 53, name: 'Palutena',         slug: 'palutena',           colorValue: 0xFFC21AB5, icon: Icons.auto_awesome),
  Fighter(index: 54, name: 'Pac-Man',          slug: 'pacman',             colorValue: 0xFFB5C21A, icon: Icons.star),
  Fighter(index: 55, name: 'Robin',            slug: 'reflet',             colorValue: 0xFF1AC2B5, icon: Icons.psychology),
  Fighter(index: 56, name: 'Shulk',            slug: 'shulk',              colorValue: 0xFFC2B51A, icon: Icons.flare),
  Fighter(index: 57, name: 'Bowser Jr.',       slug: 'koopa_jr',           colorValue: 0xFF1AB5E0, icon: Icons.whatshot),
  Fighter(index: 58, name: 'Duck Hunt\nDuo',   slug: 'duckhunt',           colorValue: 0xFFB51AE0, icon: Icons.pets),
  Fighter(index: 59, name: 'Ryu',              slug: 'ryu',                colorValue: 0xFFE01AB5, icon: Icons.sports_martial_arts),
  Fighter(index: 60, name: 'Ken',              slug: 'ken',                colorValue: 0xFFB5E01A, icon: Icons.local_fire_department),
  Fighter(index: 61, name: 'Cloud',            slug: 'cloud',              colorValue: 0xFF1AE0B5, icon: Icons.air),
  Fighter(index: 62, name: 'Corrin',           slug: 'kamui',              colorValue: 0xFFE0B51A, icon: Icons.diamond),
  Fighter(index: 63, name: 'Bayonetta',        slug: 'bayonetta',          colorValue: 0xFF1A1AB5, icon: Icons.auto_awesome),
  Fighter(index: 64, name: 'Inkling',          slug: 'inkling',            colorValue: 0xFFE01A1A, icon: Icons.water_drop),
  // Row 6 (partial)
  Fighter(index: 65, name: 'Ridley',           slug: 'ridley',             colorValue: 0xFF8B4513, icon: Icons.local_fire_department),
  Fighter(index: 66, name: 'Simon',            slug: 'simon',              colorValue: 0xFF4169E1, icon: Icons.shield),
  Fighter(index: 67, name: 'Richter',          slug: 'richter',            colorValue: 0xFFDC143C, icon: Icons.shield),
  Fighter(index: 68, name: 'King K. Rool',     slug: 'king_k_rool',        colorValue: 0xFF228B22, icon: Icons.whatshot),
  Fighter(index: 69, name: 'Isabelle',         slug: 'shizue',             colorValue: 0xFF8B6914, icon: Icons.eco),
  Fighter(index: 70, name: 'Incineroar',       slug: 'gaogaen',            colorValue: 0xFF8B0000, icon: Icons.local_fire_department),
  Fighter(index: 71, name: 'Piranha\nPlant',   slug: 'packun_flower',      colorValue: 0xFF2E8B57, icon: Icons.eco),
  Fighter(index: 72, name: 'Joker',            slug: 'jack',               colorValue: 0xFF4B0082, icon: Icons.diamond),
  Fighter(index: 73, name: 'Banjo &\nKazooie', slug: 'buddy',              colorValue: 0xFFD2691E, icon: Icons.music_note),
];

// Index of Toon Link in the roster (default selected)
const int kDefaultSelectedIndex = 45;

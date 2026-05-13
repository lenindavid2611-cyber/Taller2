// lib/models/pokemon.dart
//
// FASE 1 — El Modelo
// ─────────────────────────────────────────────────────────────────────────────
// Este archivo define las clases que representan los datos de un Pokémon.
// No hace llamadas a la API — solo estructura y mapea datos.
//
// Al terminar esta fase deberías poder crear un Pokemon así:
//
//   final p = Pokemon.fromJson(jsonMap);
//   p.mostrar();
//
// ─────────────────────────────────────────────────────────────────────────────

// ── Clase auxiliar ────────────────────────────────────────────────────────────
// Representa un stat individual (hp, attack, defense, etc.)
class PokemonStat {
  final String nombre;
  final int valor;

  PokemonStat(this.nombre, this.valor);
}

// ── Clase principal ───────────────────────────────────────────────────────────
class Pokemon {
  // TODO: declara los atributos privados
  //
  // La API retorna estos campos:
  //   json['id']              → int
  late int _id;
  //   json['name']            → String
  late String _name;
  //   json['height']          → int  (en decímetros  → dividir entre 10 para metros)
  late int _height;
  //   json['weight']          → int  (en hectogramos → dividir entre 10 para kg)
  late int _weight;
  //   json['base_experience'] → int
  late int _baseExperience;
  //   json['types']           → List, cada item: item['type']['name']
  late List<String> _types;
  //   json['stats']           → List, cada item: { nombre: item['stat']['name'], valor: item['base_stat'] }
  late List<PokemonStat> _stats;
  //   json['abilities']       → List, cada item: item['ability']['name']
  late List<String> _abilities;

  // late int _id;

  // late String _name;
  // ...

  // ── Constructor nombrado ───────────────────────────────────────────────────
  // TODO: implementa el constructor que extrae los datos del Map
  Pokemon.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
     _name = json['name'];
     _height = json['height'];
     _weight = json['weight'];
     _baseExperience = json['base_experience'];
     _types = (json['types'] as List)
         .map((t) => t['type']['name'] as String)
         .toList();
     _abilities = (json['abilities'] as List)
         .map((a) => a['ability']['name'] as String)
         .toList();
     _stats = (json['stats'] as List)
         .map((s) => PokemonStat(
               s['stat']['name'] as String,
               s['base_stat']    as int,
             ))
         .toList();
    // _id   = json['id'];
    // _name = json['name'];
    // ...
    //
    // PISTA para mapear la lista de tipos:
    //   _types = (json['types'] as List)
    //       .map((t) => t['type']['name'] as String)
    //       .toList();
    //
    // PISTA para mapear los stats:
    //   _stats = (json['stats'] as List)
    //       .map((s) => PokemonStat(
    //             s['stat']['name'] as String,
    //             s['base_stat']    as int,
    //           ))
    //       .toList();
  }

  // ── Getters ───────────────────────────────────────────────────────────────
  // TODO: expón cada atributo con un getter (sin setters — un Pokémon no cambia)
  // int    get id             => _id;
  int get id => _id;
  // String get name           => _name;
  String get name => _name;
  int get height => _height;
  int get weight => _weight;
  int get baseExperience => _baseExperience;
  List<String> get types => _types;
  List<String> get abilities => _abilities;
  List<PokemonStat> get stats => _stats;
  // ...

  // ── Método mostrar() ──────────────────────────────────────────────────────
  // TODO: imprime la ficha completa del Pokémon
  //
  // Salida esperada:
  //
  //   ╔══════════════════════════════════════╗
  //   ║  #25 — PIKACHU
  //   ║  Altura: 0.4m   Peso: 6.0kg   XP base: 112
  //   ║
  //   ║  Tipos:       electric
  //   ║  Habilidades: static, lightning-rod
  //   ║
  //   ║  Stats:
  //   ║    hp        35  ████████░░░░░░░░
  //   ║    attack    55  █████████████░░░
  //   ║    defense   40  ██████████░░░░░░
  //   ║    speed     50  ████████████░░░░
  //   ╚══════════════════════════════════════╝
  void mostrar() {
    // PISTA: usa _barra() para generar la barra de cada stat
    print('╔══════════════════════════════════════╗');
    print('║  #$id — ${name.toUpperCase()}');
    print('║  Altura: ${height / 10}m   Peso: ${weight / 10}kg   XP base: $baseExperience');
    print('║');
    print('║  Tipos:       ${types.join(', ')}');
    print('║  Habilidades: ${abilities.join(', ')}');
    print('║');
    print('║  Stats:');
    _stats.forEach((s) {
      print('║    ${s.nombre.padRight(10)} ${s.valor.toString().padLeft(3)}  ${_barra(s.valor)}');
    });
    print('╚══════════════════════════════════════╝');        
  }

  // ── Helper privado ────────────────────────────────────────────────────────
  // Genera una barra de progreso tipo: ████████░░░░░░░░
  String _barra(int valor, {int max = 150, int ancho = 16}) {
    final llenos = (valor / max * ancho).round().clamp(0, ancho);
    return '█' * llenos + '░' * (ancho - llenos);
  }
}

void main() {
  final json = {
    'id': 25,
    'name': 'pikachu',
    'height': 4,
    'weight': 60,
    'base_experience': 112,
    'types': [
      {'slot': 1, 'type': {'name': 'electric'}}
    ],
    'stats': [
      {'base_stat': 35, 'stat': {'name': 'hp'}},
      {'base_stat': 55, 'stat': {'name': 'attack'}},
      {'base_stat': 40, 'stat': {'name': 'defense'}},
      {'base_stat': 50, 'stat': {'name': 'speed'}},
    ],
    'abilities': [
      {'ability': {'name': 'static'},       'is_hidden': false},
      {'ability': {'name': 'lightning-rod'}, 'is_hidden': true},
    ],
  };

  final p = Pokemon.fromJson(json);
  p.mostrar();
}


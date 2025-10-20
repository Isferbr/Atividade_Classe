// ======================
// Classe Animal (superclasse)
// ======================
class Animal {
  String _nome = "";
  String _raca = "";

  Animal();
  Animal.comDados(this._nome, this._raca);

  Animal.opcional({String nome = "", String raca = ""}) {
    _nome = nome;
    _raca = raca;
  }

  String get nome => _nome;
  String get raca => _raca;

  set nome(String valor) {
    if (valor.isNotEmpty) _nome = valor;
  }

  set raca(String valor) {
    if (valor.isNotEmpty) _raca = valor;
  }

  void emitirSom() {
    print("$_nome faz um som genérico.");
  }

  void correr() {
    print("$_nome está correndo...");
  }
}

// ======================
// Subclasse Cachorro
// ======================
class Cachorro extends Animal {
  Cachorro.comDados(String nome, String raca) : super.comDados(nome, raca);

  @override
  void emitirSom() {
    print("$nome (Cachorro): Au au!");
  }

  @override
  void correr() {
    print("$nome está correndo atrás da bola!");
  }
}

// ======================
// Subclasse Cavalo
// ======================
class Cavalo extends Animal {
  Cavalo.comDados(String nome, String raca) : super.comDados(nome, raca);

  @override
  void emitirSom() {
    print("$nome (Cavalo): Hiiiinnn in in!");
  }

  @override
  void correr() {
    print("$nome está galopando pelo campo!");
  }
}

// ======================
// Subclasse Gato
// ======================
class Gato extends Animal {
  Gato.comDados(String nome, String raca) : super.comDados(nome, raca);

  @override
  void emitirSom() {
    print("$nome (Gato): Miau!");
  }

  @override
  void correr() {
    print("$nome está correndo atrás do novelo de lã!");
  }
}

// ======================
// Classe Veterinario
// ======================
class Veterinario {
  String _nome = "";

  Veterinario(this._nome);

  String get nome => _nome;
  set nome(String valor) {
    if (valor.isNotEmpty) _nome = valor;
  }

  void examinar(Animal animal) {
    print("👨‍⚕️ Veterinário $_nome está examinando ${animal.nome}...");
    animal.emitirSom();
    print("");
  }
}

// ======================
// Classe Zoologico
// ======================
class Zoologico {
  // 10 jaulas (lista de animais)
  List<Animal> _jaulas = List.filled(10, Animal(), growable: false);

  Zoologico(List<Animal> animais) {
    if (animais.length == 10) {
      _jaulas = animais;
    } else {
      print("⚠️ O zoológico deve ter exatamente 10 animais!");
    }
  }

  void visitarJaulas() {
    print("=== Visitando o Zoológico ===\n");
    for (int i = 0; i < _jaulas.length; i++) {
      var animal = _jaulas[i];
      print("Jaula ${i + 1}: ${animal.nome}");
      animal.emitirSom();
      animal.correr();
      print(""); // linha em branco para separar
    }
  }
}

// ======================
// Programa principal (teste)
// ======================
void main() {
  // Criação de 10 animais diferentes
  var animais = <Animal>[
    Cachorro.comDados("Rex", "Labrador"),
    Cavalo.comDados("Pé de Pano", "Mangalarga"),
    Gato.comDados("Mimi", "Siamês"),
    Cachorro.comDados("Bolt", "Husky"),
    Gato.comDados("Luna", "Persa"),
    Cavalo.comDados("Trovão", "Puro Sangue"),
    Cachorro.comDados("Max", "Poodle"),
    Gato.comDados("Nina", "Angorá"),
    Cavalo.comDados("Relâmpago", "Mustang"),
    Cachorro.comDados("Bob", "Beagle"),
  ];

  // Criação do zoológico
  var zoo = Zoologico(animais);

  // Percorrer todas as jaulas
  zoo.visitarJaulas();
}

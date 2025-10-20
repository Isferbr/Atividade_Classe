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
// Programa principal (polimorfismo)
// ======================
void main() {
  // Lista de animais (tipo base)
  List<Animal> animais = [
    Cachorro.comDados("Rex", "Labrador"),
    Cavalo.comDados("Pé de Pano", "Mangalarga"),
    Gato.comDados("Mimi", "Siamês"),
  ];

  print("=== Emissão de sons (polimorfismo) ===");

  // Chamada polimórfica: não importa o tipo real do animal
  for (var animal in animais) {
    animal.emitirSom();
  }
}

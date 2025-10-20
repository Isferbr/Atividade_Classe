// ======================
// Classe Animal (superclasse)
// ======================
class Animal {
  // Atributos privados
  String _nome = "";
  String _raca = "";

  // Construtor padrão
  Animal();

  // Construtor com parâmetros obrigatórios
  Animal.comDados(this._nome, this._raca);

  // Construtor com parâmetros opcionais nomeados
  Animal.opcional({String nome = "", String raca = ""}) {
    _nome = nome;
    _raca = raca;
  }

  // Getters (seletores)
  String get nome => _nome;
  String get raca => _raca;

  // Setters (modificadores)
  set nome(String valor) {
    if (valor.isNotEmpty) {
      _nome = valor;
    }
  }

  set raca(String valor) {
    if (valor.isNotEmpty) {
      _raca = valor;
    }
  }

  // Métodos comuns a todos os animais
  void emitirSom() {
    print("$_nome faz um som genérico.");
  }

  void correr() {
    print("$_nome está correndo...");
  }

  // Exibir informações
  void exibirInfo() {
    print("Nome: $_nome");
    print("Raça: $_raca");
  }
}

// ======================
// Subclasse Cachorro
// ======================
class Cachorro extends Animal {
  Cachorro() : super();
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
  Cavalo() : super();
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
  Gato() : super();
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
// Teste da Hierarquia de Animais
// ======================
void main() {
  // Criando os objetos
  var cachorro = Cachorro.comDados("Rex", "Labrador");
  var cavalo = Cavalo.comDados("Pé de Pano", "Mangalarga");
  var gato = Gato.comDados("Mimi", "Siamês");

  print("=== Informações ===");
  cachorro.exibirInfo();
  print("");
  cavalo.exibirInfo();
  print("");
  gato.exibirInfo();

  print("\n=== Sons ===");
  cachorro.emitirSom();
  cavalo.emitirSom();
  gato.emitirSom();

  print("\n=== Correndo ===");
  cachorro.correr();
  cavalo.correr();
  gato.correr();
}

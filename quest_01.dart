// ======================
// Classe Pessoa
// ======================
class Pessoa {
  // Atributos privados (encapsulados)
  String _nome = "";
  String _endereco = "";
  String _telefone = "";

  // Construtor padrão
  Pessoa();

  // Construtor com parâmetros obrigatórios
  Pessoa.comDados(this._nome, this._endereco, this._telefone);

  // Construtor com parâmetros opcionais nomeados
  Pessoa.opcional({String nome = "", String endereco = "", String telefone = ""}) {
    _nome = nome;
    _endereco = endereco;
    _telefone = telefone;
  }

  // Getters (seletores)
  String get nome => _nome;
  String get endereco => _endereco;
  String get telefone => _telefone;

  // Setters (modificadores)
  set nome(String valor) {
    if (valor.isNotEmpty) {
      _nome = valor;
    }
  }

  set endereco(String valor) {
    if (valor.isNotEmpty) {
      _endereco = valor;
    }
  }

  set telefone(String valor) {
    if (valor.isNotEmpty) {
      _telefone = valor;
    }
  }

  // Método para exibir as informações
  void exibirInfo() {
    print('Nome: $_nome');
    print('Endereço: $_endereco');
    print('Telefone: $_telefone');
  }
}

// ======================
// Teste da Classe Pessoa
// ======================
void main() {
  // Usando o construtor padrão
  var p1 = Pessoa();
  p1.nome = "Maria";
  p1.endereco = "Rua das Flores, 123";
  p1.telefone = "(11) 99999-9999";
  p1.exibirInfo();

  print("\n");

  // Usando o construtor com parâmetros obrigatórios
  var p2 = Pessoa.comDados("João", "Av. Central, 45", "(21) 98888-8888");
  p2.exibirInfo();

  print("\n");

  // Usando o construtor com parâmetros opcionais nomeados
  var p3 = Pessoa.opcional(nome: "Ana", telefone: "(31) 97777-7777");
  p3.exibirInfo();
}

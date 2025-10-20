import 'quest_01.dart'; // Importa a classe Pessoa

// ======================
// Classe Fornecedor (subclasse de Pessoa)
// ======================
// Subclasse Fornecedor
class Fornecedor extends Pessoa {
  double _valorCredito = 0.0;
  double _valorDivida = 0.0;

  // Construtor padrão
  Fornecedor() : super();

  // Construtor com parâmetros obrigatórios
  Fornecedor.comDados(
      String nome, String endereco, String telefone, this._valorCredito, this._valorDivida)
      : super.comDados(nome, endereco, telefone);

  // Construtor com parâmetros opcionais nomeados
  Fornecedor.opcional({
    String nome = "",
    String endereco = "",
    String telefone = "",
    double valorCredito = 0.0,
    double valorDivida = 0.0,
  }) : super.opcional(nome: nome, endereco: endereco, telefone: telefone) {
    _valorCredito = valorCredito;
    _valorDivida = valorDivida;
  }

  // Getters
  double get valorCredito => _valorCredito;
  double get valorDivida => _valorDivida;

  // Setters
  set valorCredito(double valor) {
    if (valor >= 0) _valorCredito = valor;
  }

  set valorDivida(double valor) {
    if (valor >= 0) _valorDivida = valor;
  }

  // Método para calcular saldo disponível
  double obterSaldo() => _valorCredito - _valorDivida;

  // Sobrescreve método para exibir informações
  @override
  void exibirInfo() {
    super.exibirInfo(); // chama método da superclasse
    print("Valor de Crédito: R\$ ${_valorCredito.toStringAsFixed(2)}");
    print("Valor da Dívida: R\$ ${_valorDivida.toStringAsFixed(2)}");
    print("Saldo Disponível: R\$ ${obterSaldo().toStringAsFixed(2)}");
  }
}

// ======================
// Teste da Classe Fornecedor
// ======================
void main() {
  // Exemplo de uso da classe Fornecedor
  var f1 = Fornecedor.comDados(
      "Loja ABC", "Rua das Indústrias, 500", "(11) 3333-4444", 15000.0, 4500.0);

  f1.exibirInfo();

  print("\n");

  var f2 = Fornecedor.opcional(
      nome: "Distribuidora XPTO",
      endereco: "Av. Central, 999",
      telefone: "(21) 98888-7777",
      valorCredito: 20000.0,
      valorDivida: 12000.0);

  f2.exibirInfo();
}

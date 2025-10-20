import 'quest_01.dart'; // Importa a classe Pessoa
import 'quest_03.dart'; // Importa a classe Empregado

// ======================
// Classe Administrador
// ======================
class Administrador extends Empregado {
  double _ajudaDeCusto = 0.0;

  Administrador();
  Administrador.comDados(
      String nome,
      String endereco,
      String telefone,
      int codigoSetor,
      double salarioBase,
      double imposto,
      this._ajudaDeCusto)
      : super.comDados(nome, endereco, telefone, codigoSetor, salarioBase, imposto);

  // Getter e Setter
  double get ajudaDeCusto => _ajudaDeCusto;
  set ajudaDeCusto(double valor) => _ajudaDeCusto = valor;

  // Sobrescreve calcularSalario para incluir ajuda de custo
  @override
  double calcularSalario() {
    return super.calcularSalario() + _ajudaDeCusto;
  }

  @override
  void exibirInfo() {
    super.exibirInfo();
    print('Ajuda de Custo: R\$ $_ajudaDeCusto');
    print('Salário Total com Ajuda de Custo: R\$ ${calcularSalario()}');
  }
}

// ======================
// Teste da Classe Administrador
// ======================
void main() {
  var admin1 = Administrador.comDados(
      'Lucas Almeida',
      'Av. Paulista, 1000',
      '(11) 99999-5555',
      10,
      7000.0,
      0.15,
      1200.0);

  print('--- Administrador 1 ---');
  admin1.exibirInfo();

  // Alterando ajuda de custo via setter
  admin1.ajudaDeCusto = 1500.0;
  print('\nApós alteração da ajuda de custo:');
  admin1.exibirInfo();
}
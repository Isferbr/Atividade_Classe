import 'quest_01.dart'; // Importa a classe Pessoa
import 'quest_03.dart'; // Importa a classe Empregado

// ======================
// Classe Vendedor
// ======================
class Vendedor extends Empregado {
  double _valorVendas = 0.0;
  double _comissao = 0.0; // percentual em decimal (ex: 0.1 = 10%)

  Vendedor();
  Vendedor.comDados(
      String nome,
      String endereco,
      String telefone,
      int codigoSetor,
      double salarioBase,
      double imposto,
      this._valorVendas,
      this._comissao)
      : super.comDados(nome, endereco, telefone, codigoSetor, salarioBase, imposto);

  // Getters e Setters
  double get valorVendas => _valorVendas;
  set valorVendas(double valor) => _valorVendas = valor;

  double get comissao => _comissao;
  set comissao(double valor) => _comissao = valor;

  // Sobrescreve calcularSalario para incluir comissão
  @override
  double calcularSalario() {
    return super.calcularSalario() + (_valorVendas * _comissao);
  }

  @override
  void exibirInfo() {
    super.exibirInfo();
    print('Valor das Vendas: R\$ $_valorVendas');
    print('Comissão: ${_comissao * 100}%');
    print('Salário Total com Comissão: R\$ ${calcularSalario()}');
  }
}

// ======================
// Teste da Classe Vendedor
// ======================
void main() {
  var vend1 = Vendedor.comDados(
      'Mariana Costa',
      'Av. Brasil, 500',
      '(21) 98888-4444',
      2,
      2500.0,
      0.1, // 10% de imposto
      10000.0, // valor das vendas
      0.05); // 5% de comissão

  print('--- Vendedor 1 ---');
  vend1.exibirInfo();

  // Alterando vendas e comissão via setters
  vend1.valorVendas = 12000.0;
  vend1.comissao = 0.08; // 8%
  print('\nApós atualização das vendas e comissão:');
  vend1.exibirInfo();
}


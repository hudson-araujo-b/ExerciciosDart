void main() {
  Carro carro = Carro();
  carro.modelo = 'Mustang';
  carro.veloAtual = 160;
  carro.veloMax = 340;
  carro.desligar();
  carro.acelerar(40);
  carro.ligar();
  carro.acelerar(60);
  carro.acelerar(150);
  carro.frear();
  carro.frear();
  carro.desligar();
  carro.ligar();
}

class Carro
{
  late String modelo;
  late int veloAtual;
  late int veloMax;
  bool ligado = false;
  
  void ligar()
  {
    if(!ligado){
      ligado = true;
      print('$ligado, O carro foi ligado');
    }
    else{
      print('$ligado, O carro já está ligado');
    }
  }
  
  void desligar()
  {
    if(ligado){
      ligado = false;
      print('$ligado, O carro foi desligado');
    }
    else{
      print('$ligado, O carro já está desligado');
    }
  }
  
  void acelerar(int qtd)
  {
    if(ligado && (veloAtual+qtd) <= veloMax){
      print('Velocidade atual: $veloAtual km/h. Aceleração iniciada');
      veloAtual += qtd;
      print('Velocidade atual: $veloAtual km/h. Aceleração finalizada');
    }
    else if(ligado){
      print('Velocidade atual: $veloAtual km/h. Aceleração iniciada');
      veloAtual += veloMax - veloAtual; 
      print('Velocidade atual: $veloAtual km/h. Aceleração finalizada');
    }
    else{
      print('$ligado, O carro está desligado e não pode acelerar');
    }
  }
  void frear()
  {
    if(veloAtual > 0){
      print('Freio ativado');
      veloAtual = 0;
      print('Velocidade atual: $veloAtual km/h');
    }
    else{
      print('O carro já está parado. Velocidade atual: $veloAtual km/h');
    }
  }
  
}

extends Node
class_name PalmadaDoSoldado

## Palmada do Soldado: o policial da ronda fecha o olho por dinheiro.
## Pagar a palmada zera o Calor na hora — o preço cresce com o tamanho
## do Calor (R$10 por ponto). Nao resolve prisao em flagrante e nao
## apaga o que o cofre nao esconde: e so para a ronda de hoje.

const PRECO_POR_PONTO := 10

static func preco() -> int:
	return int(Calor.nivel) * PRECO_POR_PONTO

static func pagar() -> bool:
	var valor := preco()
	if Calor.nivel <= 0.0 or Grana.grana < valor:
		return false
	Grana.gastar(valor)
	Calor.zerar()
	return true

class_name ToalhaDePraiaDoBar
extends RefCounted

## Fatia 2683: a toalha de praia do bar pendurada na janela, lembranca do veraneio que o dono nunca foi de novo

const PRECO_TOALHAPRAIA := 6898
const GORJETA_TOALHAPRAIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHAPRAIA)
	comprada = true

static func gorjeta_toalhapraia() -> int:
	return GORJETA_TOALHAPRAIA if comprada else 0

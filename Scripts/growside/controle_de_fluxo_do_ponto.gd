class_name ControleDeFluxoDoPonto
extends RefCounted

## Fatia 3766: Controle de Fluxo do Ponto, O controle de fluxo do ponto de venda organizava a passagem dos passageiros..

const PRECO_FLUXO := 9429
const GORJETA_FLUXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLUXO)
	comprada = true

static func gorjeta_fluxo() -> int:
	return GORJETA_FLUXO if comprada else 0

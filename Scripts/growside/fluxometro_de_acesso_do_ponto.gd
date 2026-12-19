class_name FluxometroDeAcessoDoPonto
extends RefCounted

## Fatia 3836: Fluxometro de Acesso do Ponto, O fluxometro de acesso do ponto de venda media o fluxo de passageiros..

const PRECO_FLUXO := 9499
const GORJETA_FLUXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLUXO)
	comprada = true

static func gorjeta_fluxo() -> int:
	return GORJETA_FLUXO if comprada else 0

class_name FluxometroDeSaidaDoPonto
extends RefCounted

## Fatia 3846: Fluxometro de Saida do Ponto, O fluxometro de saida do ponto de venda media o fluxo de passageiros..

const PRECO_FLUXO := 9509
const GORJETA_FLUXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLUXO)
	comprada = true

static func gorjeta_fluxo() -> int:
	return GORJETA_FLUXO if comprada else 0

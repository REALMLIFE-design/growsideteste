class_name FluxometroDoPonto
extends RefCounted

## Fatia 3816: Fluxometro do Ponto, O fluxometro do ponto de venda media o fluxo de passageiros na plataforma..

const PRECO_FLUXO := 9479
const GORJETA_FLUXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLUXO)
	comprada = true

static func gorjeta_fluxo() -> int:
	return GORJETA_FLUXO if comprada else 0

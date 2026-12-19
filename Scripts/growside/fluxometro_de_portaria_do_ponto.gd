class_name FluxometroDePortariaDoPonto
extends RefCounted

## Fatia 3826: Fluxometro de Portaria do Ponto, O fluxometro de portaria do ponto de venda media o fluxo de passageiros..

const PRECO_FLUXO := 9489
const GORJETA_FLUXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLUXO)
	comprada = true

static func gorjeta_fluxo() -> int:
	return GORJETA_FLUXO if comprada else 0

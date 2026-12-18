class_name BandejaDoDoseDoAdego
extends RefCounted

## Fatia 3040: a bandeja do dose do adego de lata polida levava os copos da rodada numa viagem só e a visita que segurou a bandeja do dose não derrubou gota nenhuma e cada visita rendia prata

const PRECO_BANDEJADOSE := 7969
const GORJETA_BANDEJADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJADOSE)
	comprada = true

static func gorjeta_bandejadose() -> int:
	return GORJETA_BANDEJADOSE if comprada else 0

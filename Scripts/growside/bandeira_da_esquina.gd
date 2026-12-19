class_name BandeiraDaEsquina
extends RefCounted

## Fatia 1814: a bandeira da esquina tremulava no poste da festa da rua e a visita que via a bandeira da esquina já sabia que tinha forró no sábado e cada visita rendia prata

const PRECO_bandeira := 4291
const GORJETA_bandeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandeira)
	comprada = true

static func gorjeta_bandeira() -> int:
	return GORJETA_bandeira if comprada else 0

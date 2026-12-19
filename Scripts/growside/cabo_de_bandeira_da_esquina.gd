class_name CaboDeBandeiraDaEsquina
extends RefCounted

## Fatia 3865: Cabo de Bandeira da Esquina, O cabo de bandeira da esquina suportava a bandeira da banca..

const PRECO_BANDEIRA := 9528
const GORJETA_BANDEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEIRA)
	comprada = true

static func gorjeta_bandeira() -> int:
	return GORJETA_BANDEIRA if comprada else 0

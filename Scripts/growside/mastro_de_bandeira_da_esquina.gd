class_name MastroDeBandeiraDaEsquina
extends RefCounted

## Fatia 3870: Mastro de Bandeira da Esquina, O mastro de bandeira da esquina sustentava a bandeira da banca..

const PRECO_MASTRO_3870 := 9533
const GORJETA_MASTRO_3870 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MASTRO_3870)
	comprada = true

static func gorjeta_mastro_3870() -> int:
	return GORJETA_MASTRO_3870 if comprada else 0

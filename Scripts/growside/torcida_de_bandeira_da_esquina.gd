class_name TorcidaDeBandeiraDaEsquina
extends RefCounted

## Fatia 2044: a torcida de bandeira da esquina esticou as flâmulas no dia do classico com os varais improvisados de sempre e a molecada que pendurou a torcida de bandeira da esquina e cada visita rendia prata

const PRECO_TORCIDABANDEIRA := 4981
const GORJETA_TORCIDABANDEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORCIDABANDEIRA)
	comprada = true

static func gorjeta_torcidabandeira() -> int:
	return GORJETA_TORCIDABANDEIRA if comprada else 0

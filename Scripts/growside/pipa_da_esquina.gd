class_name PipaDaEsquina
extends RefCounted

## Fatia 1799: a pipa da esquina subia no vento do fim de tarde e a molecada que soltava a pipa da esquina roubava a linha do vizinho na brincadeira e cada visita rendia prata

const PRECO_pipa := 4246
const GORJETA_pipa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pipa)
	comprada = true

static func gorjeta_pipa() -> int:
	return GORJETA_pipa if comprada else 0

class_name NinhoDoPomboDaEsquina
extends RefCounted

## Fatia 2754: o ninho do pombo da esquina morava na fresta do muro da praça e a visita que olhava o ovinho da pomba levava o bilhete do pombeiro e cada visita rendia prata

const PRECO_NINHOPOMBO := 7111
const GORJETA_NINHOPOMBO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NINHOPOMBO)
	comprada = true

static func gorjeta_ninhopombo() -> int:
	return GORJETA_NINHOPOMBO if comprada else 0

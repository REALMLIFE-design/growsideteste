class_name PombaDaEsquina
extends RefCounted

## Fatia 2354: pomba do telhado da esquina pousava no dedo e cada visita rendia prata

const PRECO_POMBA := 5911
const GORJETA_POMBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POMBA)
	comprada = true

static func gorjeta_pomba() -> int:
	return GORJETA_POMBA if comprada else 0

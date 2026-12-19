class_name RevisteiroDaEsquina
extends RefCounted

## Fatia 3664: Revisteiro da Esquina, O revisteiro da esquina exibia as revistas da semana para a visita..

const PRECO_REVISTA := 9327
const GORJETA_REVISTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REVISTA)
	comprada = true

static func gorjeta_revista() -> int:
	return GORJETA_REVISTA if comprada else 0

class_name PonchoDaEsquina
extends RefCounted

## Fatia 3630: Poncho da Esquina, O poncho da esquina protegia a banca da chuva de verao..

const PRECO_CHUVA := 9293
const GORJETA_CHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHUVA)
	comprada = true

static func gorjeta_chuva() -> int:
	return GORJETA_CHUVA if comprada else 0

class_name CestoDeLixoDaEsquina
extends RefCounted

## Fatia 3491: Cesto de lixo, o cesto de lixo na esquina guardava o lixo da banca e mantinha a rua limpa.

const PRECO_LIXO := 9154
const GORJETA_LIXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXO)
	comprada = true

static func gorjeta_lixo() -> int:
	return GORJETA_LIXO if comprada else 0

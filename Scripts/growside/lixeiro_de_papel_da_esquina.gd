class_name LixeiroDePapelDaEsquina
extends RefCounted

## Fatia 3634: Lixeiro de Papel da Esquina, O lixeiro de papel da esquina mantinha a banca limpa para a visita..

const PRECO_LIXO := 9297
const GORJETA_LIXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXO)
	comprada = true

static func gorjeta_lixo() -> int:
	return GORJETA_LIXO if comprada else 0

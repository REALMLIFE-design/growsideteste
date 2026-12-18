class_name TampoDaEsquina
extends RefCounted

## Fatia 2709: o tampo de vidro na esquina virava a mesa do dominó e a visita que chegava para ver o jogo ficava ate o fim da partida e cada visita rendia prata

const PRECO_TAMPO := 6976
const GORJETA_TAMPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPO)
	comprada = true

static func gorjeta_tampo() -> int:
	return GORJETA_TAMPO if comprada else 0

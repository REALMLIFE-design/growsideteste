class_name JogoDaEsquina
extends RefCounted

## Fatia 1704: o jogo da esquina reunia a turma no banco da calçada e a visita que parava no jogo da esquina virava torcedor do time da rua e cada visita rendia prata

const PRECO_jogo := 3961
const GORJETA_jogo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jogo)
	comprada = true

static func gorjeta_jogo() -> int:
	return GORJETA_jogo if comprada else 0

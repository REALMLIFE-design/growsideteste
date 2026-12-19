class_name AmarelinhaDaEsquina
extends RefCounted

## Fatia 3594: Amarelinha da Esquina, A amarelinha da esquina entretetinha as criancas enquanto a banca não abria..

const PRECO_JOGO := 9257
const GORJETA_JOGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JOGO)
	comprada = true

static func gorjeta_jogo() -> int:
	return GORJETA_JOGO if comprada else 0

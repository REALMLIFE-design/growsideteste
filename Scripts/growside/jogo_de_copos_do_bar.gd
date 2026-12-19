class_name JogoDeCoposDoBar
extends RefCounted

## Fatia 1978: o jogo de copos do bar brilhou na prateleira com o toque da garrafa e o fregues que brindou no jogo de copos do bar cantou a rodada inteira com a turma e cada visita rendia prata

const PRECO_JOGOCOPOS := 4783
const GORJETA_JOGOCOPOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JOGOCOPOS)
	comprada = true

static func gorjeta_jogocopos() -> int:
	return GORJETA_JOGOCOPOS if comprada else 0

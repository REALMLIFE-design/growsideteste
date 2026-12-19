class_name TabuleiroDeDamaDaEsquina
extends RefCounted

## Fatia 1294: o tabuleiro de dama pintado na caixa de banana da esquina puxava campeonato de calçada e a rodada de espectadores não deixava ninguém ir embora e cada visita rendia prata

const PRECO_DAMA := 2731
const GORJETA_DAMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DAMA)
	comprada = true

static func gorjeta_dama() -> int:
	return GORJETA_DAMA if comprada else 0

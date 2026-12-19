class_name PosteDaRodagemDaEsquina
extends RefCounted

## Fatia 1724: o poste da rodagem da esquina marcava o ponto final da linha da noite e a visita que descia no poste da rodagem da esquina despedida da rodada e cada visita rendia prata

const PRECO_posterodagem := 4021
const GORJETA_posterodagem := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_posterodagem)
	comprada = true

static func gorjeta_posterodagem() -> int:
	return GORJETA_posterodagem if comprada else 0

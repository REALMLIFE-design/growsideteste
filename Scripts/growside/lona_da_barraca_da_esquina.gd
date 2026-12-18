class_name LonaDaBarracaDaEsquina
extends RefCounted

## Fatia 2994: a lona da barraca da esquina azul de cinco metros cobria a banca na chuva de sempre e a visita que esticou a lona da barraca salvou a feira do dia inteira e cada visita rendia prata

const PRECO_LONABARRACA := 7831
const GORJETA_LONABARRACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LONABARRACA)
	comprada = true

static func gorjeta_lonabarraca() -> int:
	return GORJETA_LONABARRACA if comprada else 0

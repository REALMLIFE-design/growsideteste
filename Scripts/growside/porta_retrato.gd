extends RefCounted
class_name PortaRetratoDaLaje

## Fatia 195: o porta-retrato da laje, comprado na Loja por R$240:
## a moldura com a foto da galera da quebrada pendurada na laje —
## com o porta-retrato na vista do soldado, a palmada da ronda sai
## por R$6 o ponto em vez de R$7. Cara de família nega palmada.

const PRECO_PORTA := 240
const REDUCAO_EXTRA := 0.1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PORTA):
		return false
	comprada = true
	return true

static func reducao_extra() -> float:
	if comprada:
		return REDUCAO_EXTRA
	return 0.0

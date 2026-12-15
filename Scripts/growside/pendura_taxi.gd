extends RefCounted
class_name PenduraDoRetrovisor

## Fatia 346: a pendura de contas e fitinhas que o Nino amarrou no
## retrovisor do taxi, comprada no celular por R$230: passageiro
## acha estiloso, pede a bênção do corre e deixa a gorjeta da
## proteção a cada corrida.

const PRECO_PENDURA := 230
const GORJETA_POR_CORRIDA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PENDURA):
		return false
	comprada = true
	return true

static func gorjeta_protecao() -> int:
	if comprada:
		return GORJETA_POR_CORRIDA
	return 0

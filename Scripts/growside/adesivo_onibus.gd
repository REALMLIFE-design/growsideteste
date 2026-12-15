extends RefCounted
class_name AdesivoDoOnibus

## Fatia 353: os adesivos de banda que a galera cola no onibus da
## linha, comprados no celular por R$230: o cobrador vira curador
## do som e cada corrida de cobrador rende o gorjeta do som da linha.

const PRECO_ADESIVO := 230
const GORJETA_POR_CORRIDA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ADESIVO):
		return false
	comprada = true
	return true

static func som_da_linha() -> int:
	if comprada:
		return GORJETA_POR_CORRIDA
	return 0

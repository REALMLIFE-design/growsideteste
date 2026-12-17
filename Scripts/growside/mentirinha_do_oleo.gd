extends RefCounted
class_name MentirinhaDoOleo

## Fatia 872: cada visita rende +R$11
## a mentirinha que o mecânico contava para o freguês levar óleo a mais

const PRECO_MENTIRINHA := 1474
const GORJETA_MENTIRINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MENTIRINHA):
		return false
	comprada = true
	return true

static func gorjeta_mentirinha() -> int:
	if comprada:
		return GORJETA_MENTIRINHA
	return 0

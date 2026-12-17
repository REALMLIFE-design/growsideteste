extends RefCounted
class_name PerfumeDoBolso

## Fatia 436: o perfume de bolso comprado do cheirador do baile,
## comprado no celular por R$240: mesmo errando o beat, um borrifão
## rende +R$10 de consolo do cliente que sai cheiroso mesmo assim.

const PRECO_PERFUME := 240
const CONSOLO_PERFUME := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PERFUME):
		return false
	comprada = true
	return true

static func consolo_perfume() -> int:
	if comprada:
		return CONSOLO_PERFUME
	return 0

extends RefCounted
class_name AnelDoChefao

## Fatia 578: o anel de sinete que carimba
## as decisoes do chefao, comprado por
## R$592: cada visita rende +R$11 do respeito
## do capanga que viu o sinete brilhar.

const PRECO_ANEL := 592
const GORJETA_ANEL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ANEL):
		return false
	comprada = true
	return true

static func gorjeta_anel() -> int:
	if comprada:
		return GORJETA_ANEL
	return 0

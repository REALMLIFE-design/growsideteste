extends RefCounted
class_name DifusorDaQuadra

## Fatia 454: o difusor de lavanda pendurado no poste da quadra,
## comprado no celular por R$242: tremida que acontece com cheiro
## bom no ar rende +R$11 do desconto da vizinhança calma.

const PRECO_DIFUSOR := 242
const GORJETA_DIFUSOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DIFUSOR):
		return false
	comprada = true
	return true

static func gorjeta_difusor() -> int:
	if comprada:
		return GORJETA_DIFUSOR
	return 0

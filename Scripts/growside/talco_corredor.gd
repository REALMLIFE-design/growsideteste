extends RefCounted
class_name TalcoDoCorredor

## Fatia 451: a latinha de talco que seca o suor antes da ronda,
## comprada no celular por R$239: zelador chegando cheiroso no
## corredor rende +R$10 de gorjeta da ronda fresca.

const PRECO_TALCO := 239
const GORJETA_TALCO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TALCO):
		return false
	comprada = true
	return true

static func gorjeta_talco() -> int:
	if comprada:
		return GORJETA_TALCO
	return 0

extends RefCounted
class_name SerpentinaDoEvento

## Fatia 602: a serpentina de papel crepe
## que enrola o pescoço do convidado,
## comprada por R$664: cada visita rende
## +R$11 da risada da trilha
## colorida no chão.

const PRECO_SERPENTINA := 664
const GORJETA_SERPENTINA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SERPENTINA):
		return false
	comprada = true
	return true

static func gorjeta_serpentina() -> int:
	if comprada:
		return GORJETA_SERPENTINA
	return 0

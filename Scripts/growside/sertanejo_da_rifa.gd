extends RefCounted
class_name SertanejoDaRifa

## Fatia 877: cada visita rende +R$11
## o sertanejo ao vivo que atraía gente para a mesa da rifa

const PRECO_SERTANEJO := 1489
const GORJETA_SERTANEJO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SERTANEJO):
		return false
	comprada = true
	return true

static func gorjeta_sertanejo() -> int:
	if comprada:
		return GORJETA_SERTANEJO
	return 0

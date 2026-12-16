extends RefCounted
class_name CortinaDaSala

## Fatia 575: a cortina de veludo vinho que
## fecha a janela da sala vip, comprada por
## R$583: cada visita rende +R$11 da caixinha
## do convidado que conversou na penumbra
## confortável do sofá.

const PRECO_CORTINA := 583
const GORJETA_CORTINA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CORTINA):
		return false
	comprada = true
	return true

static func gorjeta_cortina() -> int:
	if comprada:
		return GORJETA_CORTINA
	return 0

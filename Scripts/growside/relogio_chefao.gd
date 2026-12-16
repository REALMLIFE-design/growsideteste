extends RefCounted
class_name RelogioDoChefao

## Fatia 682: cada visita rende +R$11
## o relogio que atrasava na hora do pagamento

const PRECO_RELOGIO := 904
const GORJETA_RELOGIO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RELOGIO):
		return false
	comprada = true
	return true

static func gorjeta_relogio() -> int:
	if comprada:
		return GORJETA_RELOGIO
	return 0

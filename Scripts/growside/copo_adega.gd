extends RefCounted
class_name CopoDaAdega

## Fatia 648: cada visita rende +R$11
## o copo que so entrava na boa hora

const PRECO_COPO_ADEGA := 802
const GORJETA_COPO_ADEGA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COPO_ADEGA):
		return false
	comprada = true
	return true

static func gorjeta_copo_adega() -> int:
	if comprada:
		return GORJETA_COPO_ADEGA
	return 0

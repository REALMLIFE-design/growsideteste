class_name CabideDeCasacosDoPonto
extends RefCounted

## Fatia 1552: o cabide de casacos do ponto recebia o agasalho do frio da manhã e a visita que pendurava o casaco ficava mais tempo na loja e cada visita rendia prata

const PRECO_cabide := 3505
const GORJETA_cabide := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cabide)
	comprada = true

static func gorjeta_cabide() -> int:
	return GORJETA_cabide if comprada else 0

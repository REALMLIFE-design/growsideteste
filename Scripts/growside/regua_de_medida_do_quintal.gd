class_name ReguaDeMedidaDoQuintal
extends RefCounted

## Fatia 3868: Regua de Medida do Quintal, A regua de medida do quintal media a distancia dos canteiros..

const PRECO_MEDIDAS := 9531
const GORJETA_MEDIDAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MEDIDAS)
	comprada = true

static func gorjeta_medidas() -> int:
	return GORJETA_MEDIDAS if comprada else 0

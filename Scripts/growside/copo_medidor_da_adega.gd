class_name CopoMedidorDaAdega
extends RefCounted

## Fatia 1660: o copo medidor da adega marcava a dose justa da venda a granel do balcão e o fregues que via o copo medidor encher confiava na medida da casa e cada visita rendia prata

const PRECO_medidor := 3829
const GORJETA_medidor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_medidor)
	comprada = true

static func gorjeta_medidor() -> int:
	return GORJETA_medidor if comprada else 0

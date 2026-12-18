class_name SacolaDeComprasDoPonto
extends RefCounted

## Fatia 1942: a sacola de compras do ponto carregava o enxoval da semana no cabo trançado e a visita que levava a sacola de compras do ponto voltava com o pão pra fora do braço e cada visita rendia prata

const PRECO_sacolacompras := 4675
const GORJETA_sacolacompras := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sacolacompras)
	comprada = true

static func gorjeta_sacolacompras() -> int:
	return GORJETA_sacolacompras if comprada else 0

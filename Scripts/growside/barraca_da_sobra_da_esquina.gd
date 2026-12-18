class_name BarracaDaSobraDaEsquina
extends RefCounted

## Fatia 2959: a barraca da sobra da esquina de lona azul montava onde o jambeiro dava a sombra certa e a visita que armou a barraca da sobra ganhou a clientela da tarde inteira e cada visita rendia prata

const PRECO_BARRACASOBRA := 7726
const GORJETA_BARRACASOBRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRACASOBRA)
	comprada = true

static func gorjeta_barracasobra() -> int:
	return GORJETA_BARRACASOBRA if comprada else 0

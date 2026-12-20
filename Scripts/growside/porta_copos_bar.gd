extends RefCounted
class_name PortaCoposDoBar

## Fatia 400: os porta-copos de cortiça que o Levi espalha no balcão
## do bar, comprados no celular por R$240: mesa sem marquinha de
## copo rende a gorjeta da cortiça a cada venda de óleo no bar.

const PRECO_PORTACOPOS := 240
const GORJETA_CORTICA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PORTACOPOS):
		return false
	comprada = true
	return true

static func gorjeta_cortica() -> int:
	if comprada:
		return GORJETA_CORTICA
	return 0

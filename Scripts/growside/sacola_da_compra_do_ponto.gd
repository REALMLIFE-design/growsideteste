class_name SacolaDaCompraDoPonto
extends RefCounted

## Fatia 3037: a sacola da compra do ponto de cordão trançado aguentava a feira inteira da volta e a visita que carregou a sacola da compra poupou as mãos da fila da tarde e cada visita rendia prata

const PRECO_SACOLACOMPRA := 7960
const GORJETA_SACOLACOMPRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOLACOMPRA)
	comprada = true

static func gorjeta_sacolacompra() -> int:
	return GORJETA_SACOLACOMPRA if comprada else 0

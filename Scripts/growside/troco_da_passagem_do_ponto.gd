class_name TrocoDaPassagemDoPonto
extends RefCounted

## Fatia 3052: o troco da passagem do ponto girava na mão do cobrador numa bandejinha de lata e a visita que esperou o troco da passagem direito recebeu a moeda contada na palma e cada visita rendia prata

const PRECO_TROCOPASSAGEM := 8005
const GORJETA_TROCOPASSAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TROCOPASSAGEM)
	comprada = true

static func gorjeta_trocopassagem() -> int:
	return GORJETA_TROCOPASSAGEM if comprada else 0

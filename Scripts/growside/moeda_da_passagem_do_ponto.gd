class_name MoedaDaPassagemDoPonto
extends RefCounted

## Fatia 2897: a moeda da passagem do ponto virava o troquinho do dia na mao do cobrador e a visita que entregava a moeda da passagem ocupava o assento da janela e cada visita rendia prata

const PRECO_MOEDAPASSAGEM := 7540
const GORJETA_MOEDAPASSAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDAPASSAGEM)
	comprada = true

static func gorjeta_moedapassagem() -> int:
	return GORJETA_MOEDAPASSAGEM if comprada else 0

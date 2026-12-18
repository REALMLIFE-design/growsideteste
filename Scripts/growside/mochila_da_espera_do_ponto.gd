class_name MochilaDaEsperaDoPonto
extends RefCounted

## Fatia 2902: a mochila da espera do ponto ficava no banco do embarque com o lanche da viagem e a visita que compartilhou o lanche da mochila da espera virou amigo do banco inteiro e cada visita rendia prata

const PRECO_MOCHILAESPERA := 7555
const GORJETA_MOCHILAESPERA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOCHILAESPERA)
	comprada = true

static func gorjeta_mochilaespera() -> int:
	return GORJETA_MOCHILAESPERA if comprada else 0

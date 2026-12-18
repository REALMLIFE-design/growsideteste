class_name GavetaDaPortaDoPonto
extends RefCounted

## Fatia 2882: a gaveta da porta do ponto guardava o caderno de linha e o giz da cobradora e a visita que abria a gaveta da porta achava o bilhete da viagem perdida e cada visita rendia prata

const PRECO_GAVETAPORTA := 7495
const GORJETA_GAVETAPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETAPORTA)
	comprada = true

static func gorjeta_gavetaporta() -> int:
	return GORJETA_GAVETAPORTA if comprada else 0

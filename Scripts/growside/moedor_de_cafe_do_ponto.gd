class_name MoedorDeCaféDoPonto
extends RefCounted

## Fatia 1462: o moedor de café manivela na parede do ponto moía o grão da semana e a visita que girava a manivela saía com o pó quente e o cheiro preso na roupa e cada visita rendia prata

const PRECO_moedorcafe := 3235
const GORJETA_moedorcafe := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moedorcafe)
	comprada = true

static func gorjeta_moedorcafe() -> int:
	return GORJETA_moedorcafe if comprada else 0

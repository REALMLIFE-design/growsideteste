class_name BanquinhoDaGuichetaDoPonto
extends RefCounted

## Fatia 2862: o banquinho da guicheta do ponto amparava a cobradora do turno inteiro e a visita que puxava o banquinho da guicheta pra sentar ouvia o causo do primeiro onibus da linha e cada visita rendia prata

const PRECO_BANQUINHOGUICHETA := 7435
const GORJETA_BANQUINHOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUINHOGUICHETA)
	comprada = true

static func gorjeta_banquinhoguicheta() -> int:
	return GORJETA_BANQUINHOGUICHETA if comprada else 0

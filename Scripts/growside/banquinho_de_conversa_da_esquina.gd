class_name BanquinhoDeConversaDaEsquina
extends RefCounted

## Fatia 1584: o banquinho de conversa da esquina recebia o causo da tarde na porta da padaria e a visita que sentava no banquinho demorava o dia inteiro e cada visita rendia prata

const PRECO_banquinho := 3601
const GORJETA_banquinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_banquinho)
	comprada = true

static func gorjeta_banquinho() -> int:
	return GORJETA_banquinho if comprada else 0

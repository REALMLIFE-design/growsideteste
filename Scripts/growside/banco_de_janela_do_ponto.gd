class_name BancoDeJanelaDoPonto
extends RefCounted

## Fatia 2757: o banco de janela do ponto era o assento de escadinha da janela de frente pro onibus e a visita que sentava na janela via o movimento da rua inteira e cada visita rendia prata

const PRECO_BANCO := 7120
const GORJETA_BANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCO)
	comprada = true

static func gorjeta_banco() -> int:
	return GORJETA_BANCO if comprada else 0

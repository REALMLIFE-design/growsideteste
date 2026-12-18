class_name CadernetaDoPonto
extends RefCounted

## Fatia 1607: a caderneta do ponto anotava a fiado da vizinha da rua de cima e a visita que pagava a caderneta entrava de cabeça erguida no sábado e cada visita rendia prata

const PRECO_caderneta := 3670
const GORJETA_caderneta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caderneta)
	comprada = true

static func gorjeta_caderneta() -> int:
	return GORJETA_caderneta if comprada else 0

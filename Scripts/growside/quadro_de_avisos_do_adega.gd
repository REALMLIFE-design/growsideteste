class_name QuadroDeAvisosDoAdega
extends RefCounted

## Fatia 3466: Quadro de avisos, o quadro de avisos na adega fixava recados da roda e guardava a conversa em pe.

const PRECO_AVISOS := 9129
const GORJETA_AVISOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVISOS)
	comprada = true

static func gorjeta_avisos() -> int:
	return GORJETA_AVISOS if comprada else 0

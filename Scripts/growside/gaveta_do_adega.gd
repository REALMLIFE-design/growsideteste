class_name GavetaDoAdega
extends RefCounted

## Fatia 3721: Gaveta da Adega, A gaveta da adega guardava as rolhas e os acessorios da degustacao..

const PRECO_GAVETA := 9384
const GORJETA_GAVETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETA)
	comprada = true

static func gorjeta_gaveta() -> int:
	return GORJETA_GAVETA if comprada else 0

class_name GuardanapoDoChurrascoDoPonto
extends RefCounted

## Fatia 3410: Guardanapo do churrasco, o guardanapo de pano do churrasco do ponto secava as mão e esquentava a conversa.

const PRECO_GUARDANAPO := 9073
const GORJETA_GUARDANAPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDANAPO)
	comprada = true

static func gorjeta_guardanapo() -> int:
	return GORJETA_GUARDANAPO if comprada else 0

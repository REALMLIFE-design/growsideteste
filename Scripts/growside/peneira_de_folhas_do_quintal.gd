class_name PeneiraDeFolhasDoQuintal
extends RefCounted

## Fatia 3938: Peneira de Folhas do Quintal, A peneira de folhas do quintal separava as folhas da dona..

const PRECO_FOLHAS_3938 := 9601
const GORJETA_FOLHAS_3938 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOLHAS_3938)
	comprada = true

static func gorjeta_folhas_3938() -> int:
	return GORJETA_FOLHAS_3938 if comprada else 0

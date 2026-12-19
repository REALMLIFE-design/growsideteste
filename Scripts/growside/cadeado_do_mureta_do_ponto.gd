class_name CadeadoDoMuretaDoPonto
extends RefCounted

## Fatia 3539: Cadeado da mureta, o cadeado da mureta no ponto trancava a caixa de ferramentas e protegia a casa.

const PRECO_MURETA := 9202
const GORJETA_MURETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURETA)
	comprada = true

static func gorjeta_mureta() -> int:
	return GORJETA_MURETA if comprada else 0

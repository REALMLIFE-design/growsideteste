class_name CadeadoDoMuretaDaEsquina
extends RefCounted

## Fatia 3529: Cadeado da mureta, o cadeado da mureta na esquina trancava a caixa de ferramentas e protegia a banca.

const PRECO_MURETA := 9192
const GORJETA_MURETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURETA)
	comprada = true

static func gorjeta_mureta() -> int:
	return GORJETA_MURETA if comprada else 0

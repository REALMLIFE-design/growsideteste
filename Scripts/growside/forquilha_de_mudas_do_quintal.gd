class_name ForquilhaDeMudasDoQuintal
extends RefCounted

## Fatia 3923: Forquilha de Mudas do Quintal, A forquilha de mudas do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_MUDAS := 9586
const GORJETA_FORQUILHA_MUDAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_MUDAS)
	comprada = true

static func gorjeta_forquilha_mudas() -> int:
	return GORJETA_FORQUILHA_MUDAS if comprada else 0

class_name ForquilhaDeMilhoDoQuintal
extends RefCounted

## Fatia 4013: Forquilha de Milho do Quintal, A forquilha de milho do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_MILHO := 9676
const GORJETA_FORQUILHA_MILHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_MILHO)
	comprada = true

static func gorjeta_forquilha_milho() -> int:
	return GORJETA_FORQUILHA_MILHO if comprada else 0

class_name VassouraDePalmaDoQuintal
extends RefCounted

## Fatia 3682: Vassoura de Palma do Quintal, A vassoura de palma do quintal varria o terreiro apos a roda de samba..

const PRECO_VARRER := 9345
const GORJETA_VARRER := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARRER)
	comprada = true

static func gorjeta_varrer() -> int:
	return GORJETA_VARRER if comprada else 0

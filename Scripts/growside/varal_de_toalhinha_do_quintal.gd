class_name VaralDeToalhinhaDoQuintal
extends RefCounted

## Fatia 2611: fio de nylon com toalhinha de rosto secando no quintal

const PRECO_VARALTOALHA := 6682
const GORJETA_VARALTOALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARALTOALHA)
	comprada = true

static func gorjeta_varaltoalha() -> int:
	return GORJETA_VARALTOALHA if comprada else 0

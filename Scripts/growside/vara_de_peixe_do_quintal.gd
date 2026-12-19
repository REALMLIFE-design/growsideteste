class_name VaraDePeixeDoQuintal
extends RefCounted

## Fatia 2686: a vara de peixe do quintal apoiada na parede da cozinha, relíquia do rio que o seu Lino pescava aos domingos

const PRECO_VARAPEIXE := 6907
const GORJETA_VARAPEIXE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARAPEIXE)
	comprada = true

static func gorjeta_varapeixe() -> int:
	return GORJETA_VARAPEIXE if comprada else 0

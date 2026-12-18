class_name CovaDoButiaDoQuintal
extends RefCounted

## Fatia 3391: A cova do butiazeiro no quintal, coco amarelo de chimiao que o Nino bate no chao pra abrir.

const PRECO_COVABUTIA := 9022
const GORJETA_COVABUTIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABUTIA)
	comprada = true

static func gorjeta_covabutia() -> int:
	return GORJETA_COVABUTIA if comprada else 0

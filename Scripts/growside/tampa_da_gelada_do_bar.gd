class_name TampaDaGeladaDoBar
extends RefCounted

## Fatia 3043: a tampa da gelada do bar de rolha nova segurou o gelo do caneco até a segunda rodada e a visita que completou a tampa da gelada brindou com a casa inteira e cada visita rendia prata

const PRECO_TAMPAGELADA := 7978
const GORJETA_TAMPAGELADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAGELADA)
	comprada = true

static func gorjeta_tampagelada() -> int:
	return GORJETA_TAMPAGELADA if comprada else 0

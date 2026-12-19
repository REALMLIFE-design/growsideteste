class_name TampaDoCaldoDoBar
extends RefCounted

## Fatia 2963: a tampa do caldo do bar de pires virado cobria a cumbuca quente da espera do colega atrasado e a visita que ergueu a tampa do caldo achou o caldo ainda fumegando e cada visita rendia prata

const PRECO_TAMPACALDO := 7738
const GORJETA_TAMPACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPACALDO)
	comprada = true

static func gorjeta_tampacaldo() -> int:
	return GORJETA_TAMPACALDO if comprada else 0

class_name GalinhaDosOvosDoQuintal
extends RefCounted

## Fatia 1951: a galinha dos ovos do quintal cacarejava o recado da manhã no poleiro da cerca e a molecada que achava o ovo da galinha dos ovos do quintal corria pro bolso da vó e cada visita rendia prata

const PRECO_galinhaovos := 4702
const GORJETA_galinhaovos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_galinhaovos)
	comprada = true

static func gorjeta_galinhaovos() -> int:
	return GORJETA_galinhaovos if comprada else 0

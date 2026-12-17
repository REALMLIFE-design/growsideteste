extends RefCounted
class_name CachimboDoChefao

## Fatia 562: o cachimbo que rende fumaca na
## mesa do chefao enquanto ele pensa o negocio,
## comprado por R$544: cada entrega rende +R$11
## da gorjeta da decisao fumegante.

const PRECO_CACHIMBO := 544
const GORJETA_CACHIMBO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CACHIMBO):
		return false
	comprada = true
	return true

static func gorjeta_cachimbo() -> int:
	if comprada:
		return GORJETA_CACHIMBO
	return 0

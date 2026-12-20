extends RefCounted
class_name LuvaDaGarupa

## Fatia 411: a luva antiderrapante que o Levi calça pra segurar o
## guidão na chuva, comprada no celular por R$260: frete firme rende a
## gorjeta da luva a cada entrega no prazo.

const PRECO_LUVA := 260
const GORJETA_GUIDAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUVA):
		return false
	comprada = true
	return true

static func gorjeta_guidao() -> int:
	if comprada:
		return GORJETA_GUIDAO
	return 0

extends RefCounted
class_name BancoDaCalcada

## Fatia 361: o banco de madeira que o Levi ganhou do seu Zé e
## encostou na banca do ponto, comprado no celular por R$230: o
## fregues senta, fuma com calma e cada venda rende a gorjeta do assento.

const PRECO_BANCO := 230
const GORJETA_POR_VENDA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANCO):
		return false
	comprada = true
	return true

static func assento_fregues() -> int:
	if comprada:
		return GORJETA_POR_VENDA
	return 0

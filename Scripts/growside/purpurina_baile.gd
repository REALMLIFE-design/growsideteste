extends RefCounted
class_name PurpurinaDoBaile

## Fatia 395: a purpurina que a dupla espalha na pista antes da
## venda, comprada no celular por R$220: baile cintilando rende o
## brilho da pista a cada venda fechada.

const PRECO_PURPURINA := 220
const BRILHO_PISTA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PURPURINA):
		return false
	comprada = true
	return true

static func brilho_pista() -> int:
	if comprada:
		return BRILHO_PISTA
	return 0

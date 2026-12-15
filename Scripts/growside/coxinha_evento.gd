extends RefCounted
class_name CoxinhaDoEvento

## Fatia 356: a caixa de coxinha que a Donda Sal frita no fim da
## festa, comprada no celular por R$240: a bandidagem sai com fome
## e cada evento encerrado rende o gorjeta do lanche da saída.

const PRECO_COXINHA := 240
const GORJETA_POR_EVENTO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COXINHA):
		return false
	comprada = true
	return true

static func lanche_fim() -> int:
	if comprada:
		return GORJETA_POR_EVENTO
	return 0

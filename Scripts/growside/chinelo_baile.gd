extends RefCounted
class_name ChineloDoBaile

## Fatia 219: o chinelo de dedo que o Levi veste só no baile,
## comprado na Loja por R$220: sem pressa de pisar errado, até a
## venda que erra o beat rende — a venda derrubada paga +R$10 de
## resenha com o fregues.

const PRECO_CHINELO := 220
const RESENHA_EXTRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHINELO):
		return false
	comprada = true
	return true

static func resenha_extra() -> int:
	if comprada:
		return RESENHA_EXTRA
	return 0

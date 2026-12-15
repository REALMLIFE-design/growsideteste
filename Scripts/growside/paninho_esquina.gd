extends RefCounted
class_name PaninhoDaEsquina

## Fatia 224: o paninho de mão que o Nino leva pendurado no bolso,
## comprado na Loja por R$220: limpou a mão, limpa a conversa —
## quando a venda treme na esquina, o fregues leva +R$10 de
## desculpa e não vai embora ressentido.

const PRECO_PANINHO := 220
const DESCULPA_EXTRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PANINHO):
		return false
	comprada = true
	return true

static func desculpa_extra() -> int:
	if comprada:
		return DESCULPA_EXTRA
	return 0

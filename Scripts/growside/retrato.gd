extends RefCounted
class_name RetratoDoComendador

## Fatia 189: o retrato do Comendador, comprado na Loja por R$280:
## a moldura com a foto do velho pendurada no caramanchao do set —
## com o retrato na vista, cada marca de respeito rende +1 ponto a
## mais no baile. Quem olha na cara do chefe nao erra a conta.

const PRECO_RETRATO := 280
const MARCAS_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RETRATO):
		return false
	comprada = true
	return true

static func marcas_extra() -> int:
	if comprada:
		return MARCAS_EXTRA
	return 0

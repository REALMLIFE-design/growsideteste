extends RefCounted
class_name AlcaDaSacola

## Fatia 211: a alça da sacola, comprada na Loja por R$230: a alça
## reforçada que aguenta a sacola de lona carregada até a gola —
## junto com a sacola do corredor e a almofada do banco de trás,
## cada venda sai com +1 unidade de brisa a mais ainda. Alça firme,
## carga cheia.

const PRECO_ALCA := 230
const UNIDADE_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ALCA):
		return false
	comprada = true
	return true

static func unidade_extra() -> int:
	if comprada:
		return UNIDADE_EXTRA
	return 0

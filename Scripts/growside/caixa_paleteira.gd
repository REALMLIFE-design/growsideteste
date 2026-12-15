extends RefCounted
class_name CaixaDaPaleteira

## Fatia 213: a caixa da paleteira, comprada na Loja por R$240: as
## caixas empilhadas na paleteira que o armazém separa pro grande
## cliente — junto com o fardo do atacado, o lote paga R$2 a mais
## por unidade. Carga arrumada vale preço de carga arrumada.

const PRECO_CAIXA := 240
const PRECO_EXTRA := 2

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA):
		return false
	comprada = true
	return true

static func preco_extra() -> int:
	if comprada:
		return PRECO_EXTRA
	return 0

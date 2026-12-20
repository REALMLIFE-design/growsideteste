extends RefCounted
class_name BandejaDeMudas

## Fatia 217: a bandeja de isopor cheia de mudinhas que o Levi arma
## na janela do trailer, comprada na Loja por R$230: cada colheita do
## quintal nasce com semente de sobra — a colheita devolve +1 semente
## a mais, e o ciclo da brisa nunca para.

const PRECO_BANDEJA := 230
const SEMENTES_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEJA):
		return false
	comprada = true
	return true

static func sementes_extra() -> int:
	if comprada:
		return SEMENTES_EXTRA
	return 0

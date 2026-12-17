extends RefCounted
class_name TorneiraDoQuintal

## Fatia 137: a torneira puxada pro quintal, comprada na Loja por
## R$220: com agua na altura da mao, a muda cresce com 2 regas em
## vez de 3 — a colheita chega mais cedo no ciclo do trailer.

const PRECO_TORNEIRA := 220
const REGAS_COM_TORNEIRA := 2
const REGAS_PADRAO := 3

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TORNEIRA):
		return false
	comprada = true
	return true

static func regas_necessarias() -> int:
	if comprada:
		return REGAS_COM_TORNEIRA
	return REGAS_PADRAO

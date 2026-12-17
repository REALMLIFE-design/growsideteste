extends RefCounted
class_name RondaDaVila

## Fatia 152: o vizinho da ronda, comprado na Loja por R$280: o senhor
## da esquina que joga dominó com os policiais da ronda. Com ele do
## lado do Nino, a palmada do soldado sai por R$7 o ponto em vez de
## R$10 — padrinho de domino desconta na hora. Nao apaga prisao em
## flagrante: so abaraça o preco da ronda de hoje.

const PRECO_RONDA := 280
const FATOR_DESCONTO := 0.7

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_RONDA):
		return false
	comprado = true
	return true

static func fator_desconto() -> float:
	if comprado:
		return FATOR_DESCONTO - PortaRetratoDaLaje.reducao_extra()
	return 1.0

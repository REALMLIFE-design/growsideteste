extends RefCounted
class_name BandejaMoedas

## Fatia 420: a bandeja de moedas no painel do táxi, comprada no
## celular por R$235: cada corrida deixa as moedinhas do troco
## escorregando pra mão do Nino, +R$10 de gorjeta por viagem.

const PRECO_BANDEJA := 235
const GORJETA_TROCO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEJA):
		return false
	comprada = true
	return true

static func gorjeta_troco() -> int:
	if comprada:
		return GORJETA_TROCO
	return 0

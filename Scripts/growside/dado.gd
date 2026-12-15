extends RefCounted
class_name DadoDoVinte

## Fatia 131: o dado viciado do vinte, comprado na Loja por R$350:
## na Mesinha da Sorte, o dobra ou nada cai cara em 55% das apostas
## em vez de 48% — a casa sente, mas o vinte dá o troco.

const PRECO_DADO := 350
const CHANCE_COM_DADO := 0.55
const CHANCE_PADRAO := 0.48

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_DADO):
		return false
	comprado = true
	return true

static func chance_ganhar() -> float:
	if comprado:
		return CHANCE_COM_DADO + FichaDaCasa.chance_bonus()
	return CHANCE_PADRAO

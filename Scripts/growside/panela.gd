extends RefCounted
class_name PanelaDePressao

## Panela de pressao: a panela de verdade, com valvula e tudo. R$260
## na Loja do celular: com a panela no quintal, o oleo sai mais
## refinado e o comprador do Baile paga R$20 a mais por unidade —
## R$75 vira R$95. Mesma brisa, oleo mais limpo, bolso mais cheio.

const PRECO_PANELA := 260
const EXTRA_POR_OLEO := 20

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PANELA):
		return false
	comprada = true
	return true

static func preco_oleo() -> int:
	# Fatia 117 (Valvula Nova): com a valvula, o extra do oleo dobra.
	return OleoDoSet.PRECO_OLEO + (ValvulaNova.extra_panela() if comprada else 0) + TampaDaPanela.preco_extra()

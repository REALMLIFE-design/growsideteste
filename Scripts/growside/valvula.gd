extends RefCounted
class_name ValvulaNova

## Valvula nova: R$340 na Loja do celular. A valvula de verdade,
## comprada na loja de ferragem, que o Levi rosca na panela — com ela
## a pressao sobe mais alto, o oleo sai ainda mais limpo e o extra
## do comprador do Baile dobra: R$20 vira R$40 por unidade.

const PRECO_VALVULA := 340
const EXTRA_COM_VALVULA := 40
const EXTRA_PADRAO := 20

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VALVULA):
		return false
	comprada = true
	return true

static func extra_panela() -> int:
	if comprada:
		return EXTRA_COM_VALVULA
	return EXTRA_PADRAO

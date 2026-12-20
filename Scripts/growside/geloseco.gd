extends RefCounted
class_name GeloSecoDaFesta

## Gelo seco da festa: R$220 na Loja do celular. O saco de gelo seco
## que o Levi enfia no isopor pra gelada nao perder o ponto — cada
## gelada vendida no baile sai por R$45 em vez de R$30, porque frio
## de verdade o fregues paga sem reclamar.

const PRECO_GELO := 220
const PRECO_GELADA_GELADA := 45
const PRECO_GELADA_PADRAO := 30

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_GELO):
		return false
	comprado = true
	return true

static func preco_gelada() -> int:
	if comprado:
		# Fatia 181 (Gelo Premium da Festa): com o gelo premium, a gelada vale o dobro.
		return PRECO_GELADA_GELADA + GeloPremiumDaFesta.preco_extra()
	return PRECO_GELADA_PADRAO

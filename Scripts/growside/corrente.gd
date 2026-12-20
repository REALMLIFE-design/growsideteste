extends RefCounted
class_name CorrenteDaBoca

## A corrente da boca: cada venda seguida sem tremedeira esquenta a
## fama do Levi na hora H. Quanto mais fechar em sequencia, mais o
## cliente paga: +10% por venda seguida, ate o teto de +50%. Uma venda
## tremida quebra a corrente na hora — a rua nao esquece.

const PASSO := 0.1
const FATOR_MAXIMO := 1.5

static var seguidas := 0
static var recorde := 0

static func fator_combo() -> float:
	# Fatia 156: com o pingente de ouro, cada elo vale 15% e o teto vai a +60%.
	if PingenteDeOuro.no_pescoco:
		return minf(1.0 + seguidas * PingenteDeOuro.PASSO_PINGENTE, PingenteDeOuro.TETO_PINGENTE)
	return minf(1.0 + seguidas * PASSO, FATOR_MAXIMO)

static func vendeu() -> void:
	seguidas += 1
	if seguidas > recorde:
		recorde = seguidas

static func quebrou() -> void:
	seguidas = 0

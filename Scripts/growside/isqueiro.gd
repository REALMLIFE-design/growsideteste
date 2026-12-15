extends RefCounted
class_name IsqueiroDaEsquina

## Fatia 146: o isqueiro da esquina, comprado na Loja por R$150:
## aquele isqueiro transparente que todo mundo da quadra conhece —
## rodar o polegar, acender o baseado, puxar conversa. A boca respira
## a cada 15s em vez de 20s e o precinho volta mais cedo.

const PRECO_ISQUEIRO := 150
const RESPIRO_COM_ISQUEIRO := 15.0
const RESPIRO_PADRAO := 20.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ISQUEIRO):
		return false
	comprada = true
	return true

static func segundos_de_respiro() -> float:
	if comprada:
		return RESPIRO_COM_ISQUEIRO
	return PrecoDaRua.SEGUNDOS_DE_RESPIRO

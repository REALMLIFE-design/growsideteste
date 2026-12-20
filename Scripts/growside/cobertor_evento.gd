extends RefCounted
class_name CobertorDoEvento

## Fatia 384: o cobertor de crochê da vó que o Levi leva dobrado
## pra entrada do evento, comprado no celular por R$270: na saída,
## quem sentiu o frio aluga um cantinho do cobertor e paga gorjeta.

const PRECO_COBERTOR := 270
const GORJETA_SAIDA_FRIO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COBERTOR):
		return false
	comprada = true
	return true

static func saida_quente() -> int:
	if comprada:
		return GORJETA_SAIDA_FRIO
	return 0

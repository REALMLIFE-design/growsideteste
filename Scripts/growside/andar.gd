extends RefCounted
class_name SegundoAndar

## Segundo andar da Sede: sobe mais um pavimento no QG, aluga o
## conjunto pra o escritorio de contas do set. Construir custa R$800
## (na porta da propria Sede, depois de compra-la): a renda da sede
## sobe de R$5 pra R$10 por minuto — andar cheio e fachada dobrada.

const PRECO_ANDAR := 800
const RENDA_EXTRA := 5

static var construido := false

static func construir() -> bool:
	if construido:
		return false
	if not SedeDaFacao.comprada:
		return false
	if not Grana.gastar(PRECO_ANDAR):
		return false
	construido = true
	return true

static func renda_extra() -> int:
	if construido:
		return RENDA_EXTRA
	return 0

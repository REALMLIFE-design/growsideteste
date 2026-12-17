extends RefCounted
class_name BuzinaDoCorre

## Fatia 144: a buzina do corre, comprada na Loja por R$200: dois
## toques curtos e o menino da equipe entende que o rolê é agora —
## a encomenda volta da rua em 40s em vez de 60s.

const PRECO_BUZINA := 200
const SEGUNDOS_COM_BUZINA := 40.0
const SEGUNDOS_PADRAO := 60.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BUZINA):
		return false
	comprada = true
	return true

static func segundos_de_rua() -> float:
	if comprada:
		return SEGUNDOS_COM_BUZINA
	return EncomendaDaEquipe.SEGUNDOS_DE_RUA

extends RefCounted
class_name BandeiraDoTaxi

## Bandeira do taxi: R$240 na Loja do celular. Conversa fiada no
## banco de trás: correndo de madrugada, o taxista devolve +R$6
## de desconto em cada corrida — o ponto vazio não paga pedágio.

const PRECO_BAND := 240
const DESCONTO_NOITE := 6

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BAND):
		return false
	comprada = true
	return true

static func desconto() -> int:
	if comprada and TurnosDaCidade.noite:
		return DESCONTO_NOITE
	return 0

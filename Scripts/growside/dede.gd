extends RefCounted
class_name PacoteDoDede

## Pacote do Dede: o Dede das Sementes fecha trato direto com o Levi.
## R$250 na Loja do celular: com o pacote fechado, cada semente
## comprada no Mercado da Brisa vem com uma de brinde — 2 por 1
## enquanto o trato durar. O Dede nunca esquece um fregues que
## paga em dia.

const PRECO_PACOTE := 250

static var fechado := false

static func fechar() -> bool:
	if fechado:
		return false
	if not Grana.gastar(PRECO_PACOTE):
		return false
	fechado = true
	return true

static func sementes_por_compra() -> int:
	if fechado:
		return 2
	return 1

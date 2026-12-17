extends RefCounted
class_name ApostilaDaPraca

## Apostila da praca: R$240 na Loja do celular. O caderno amarelado
## com as anotacoes do velho da praca — como rodar o cartao sem
## travar, qual maquina aceita. Lendo a apostila, o bico de cartao
## clonado paga R$300 em vez de R$220.

const PRECO_APOSTILA := 240
const PAGAMENTO_CARTAO_APOSTILA := 300
const PAGAMENTO_CARTAO_PADRAO := 220

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_APOSTILA):
		return false
	comprada = true
	return true

static func pagamento_cartao() -> int:
	if comprada:
		# Fatia 179 (Caneta Preta): com a caneta, o caderno da apostila fica em dia.
		return PAGAMENTO_CARTAO_APOSTILA + CanetaPreta.pagamento_extra()
	return PAGAMENTO_CARTAO_PADRAO

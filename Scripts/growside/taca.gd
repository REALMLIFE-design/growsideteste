extends RefCounted
class_name TacaDoCristal

## Fatia 153: a taça de cristal do set, comprada na Loja por R$240: a
## taça emprestada da festa do turco que ninguém sabe de onde veio.
## Servir o premium na taça de cristal muda a conversa — quem compra
## no baile paga 20% a mais pela bebida no copo fino. O Copo do
## Pandão continua valendo: as porcentagem empilha.

const PRECO_TACA := 240
const FATOR_TACA := 1.2

static var na_prateleira := false

static func comprar() -> bool:
	if na_prateleira:
		return false
	if not Grana.gastar(PRECO_TACA):
		return false
	na_prateleira = true
	return true

static func fator_premium() -> float:
	if na_prateleira:
		return FATOR_TACA
	return 1.0

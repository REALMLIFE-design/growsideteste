extends RefCounted
class_name FichaDoPalpite

## Fatia 203: a ficha do palpite, comprada na Loja por R$250: a
## ficha da Mesinha da Sorte que marca a aposta de quem entende do
## jogo — cada dobra ou nada GANHO paga R$40 extra em cima do
## prêmio. Palpite de quem joga junto com a casa.

const PRECO_FICHA := 250
const PREMIO_EXTRA := 40

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FICHA):
		return false
	comprada = true
	return true

static func premio_extra() -> int:
	if comprada:
		return PREMIO_EXTRA
	return 0

extends RefCounted
class_name CaixaDeGelo

## Fatia 128: a caixa de gelo do refrigerante, comprada na Loja por R$260,
## dobra a gorjeta do som do Sedan na esquina: R$40 em vez de R$20.

const PRECO_CAIXA := 260
const GORJETA_COM_CAIXA := 40
const GORJETA_PADRAO := 20

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA):
		return false
	comprada = true
	return true

static func gorjeta_som() -> int:
	if comprada:
		# Fatia 172 (CD Queimado): com o CD, o som do Sedan toca a playlist nova.
		return GORJETA_COM_CAIXA + CdQueimado.gorjeta_extra() + FonaoDoCamarote.gorjeta_extra()
	return GORJETA_PADRAO

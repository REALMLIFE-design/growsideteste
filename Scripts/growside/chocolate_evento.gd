extends RefCounted
class_name ChocolateDoEvento

## Fatia 363: a caixa de chocolates que o Levi guarda pra vender
## na saída do baile, comprada no celular por R$250: quem sai do
## evento leva um doce e cada evento encerrado rende o troquinho do doce.

const PRECO_CHOCOLATE := 250
const GORJETA_POR_EVENTO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHOCOLATE):
		return false
	comprada = true
	return true

static func doce_saida() -> int:
	if comprada:
		return GORJETA_POR_EVENTO
	return 0

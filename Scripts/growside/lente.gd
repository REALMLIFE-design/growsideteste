extends RefCounted
class_name LenteCristalina

## Fatia 171: a lente cristalina, comprada na Loja por R$210: a lente
## de óculos de leitura que o dentista da esquina aposenta e cede —
## encaixa no farol de LED e corta a névoa da madrugada: com o farol
## na moto, a gorjeta de quem espera o frete de noite ganha +R$10.

const PRECO_LENTE := 210
const GORJETA_EXTRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LENTE):
		return false
	comprada = true
	return true

static func gorjeta_extra() -> int:
	if comprada:
		return GORJETA_EXTRA
	return 0

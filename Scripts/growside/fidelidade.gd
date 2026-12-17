extends RefCounted
class_name FidelidadeDaEsquina

## Cartao fidelidade da esquina: R$300 na Loja do celular. Quem
## compra sempre volta — a cada 5 vendas fechadas na esquina, a
## quinta vem com gorjeta de R$40 do fregues fiel. Vender virou
## caderninho de pontos: preencheu, sacou.

const PRECO_CARTAO := 300
const CADA_VENDAS := 5
const GORJETA_FIEL := 40

static var comprado := false
static var contadas := 0

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CARTAO):
		return false
	comprado = true
	return true

static func bonus_venda() -> int:
	if not comprado:
		return 0
	contadas += 1
	if contadas % CADA_VENDAS == 0:
		# Fatia 158: com o carimbo do bairro, a gorjeta fiel sai R$70 em vez de R$40.
		return GORJETA_FIEL + CarimboDoBairro.gorjeta_extra() + SeloDoFregues.bonus_extra()
	return 0

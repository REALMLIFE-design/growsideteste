extends RefCounted
class_name RadioDoCarro

## Fatia 155: o rádio do carro, comprado na Loja por R$350: o rádio
## CD player que o Dj Miro instalou no painel — BRISA FM direto no
## corrido. Rodando com o som ligado, o recado da Smokeway corre
## melhor: cada entrega concluída paga +R$40 sujo de gorjeta do
## recado. O prazo e o Calor continuam o mesmo.

const PRECO_RADIO := 350
const BONUS_ENTREGA := 40

static var instalado := false

static func comprar() -> bool:
	if instalado:
		return false
	if not Grana.gastar(PRECO_RADIO):
		return false
	instalado = true
	return true

static func bonus_entrega() -> int:
	if instalado:
		return BONUS_ENTREGA
	return 0

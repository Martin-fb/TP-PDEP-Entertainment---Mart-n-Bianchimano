import Productora.productora

class Entrada{
    var property banda
    var property fecha

    const precioBase = 1000

    method PrecioFinal(productora) = precioBase + productora.impuesto()
}
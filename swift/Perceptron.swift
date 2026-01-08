import Foundation

// MARK: - Perceptrones simples

// MARK: - XOR con MLP simple (pesos fijos)

@_cdecl("predict_gate")
public func predict_gate(
    _ x1: Double,
    _ x2: Double,
    _ gate: Int32
) -> Double {

    switch gate {
    case 0:  // AND
        return perceptronAND(x1, x2)
    case 1:  // OR
        return perceptronOR(x1, x2)
    case 2:  // XOR
        return xorMLP(x1, x2)
    default:
        return 0
    }
}
func perceptronAND(_ x1: Double, _ x2: Double) -> Double {
    let sum = x1 * 1.0 + x2 * 1.0 - 1.5
    return sum >= 0 ? 1 : 0
}
func perceptronOR(_ x1: Double, _ x2: Double) -> Double {
    let sum = x1 * 1.0 + x2 * 1.0 - 0.5
    return sum >= 0 ? 1 : 0
}
func xorMLP(_ x1: Double, _ x2: Double) -> Double {
    let h1 = sigmoid(x1 * 5 + x2 * 5 - 7)
    let h2 = sigmoid(x1 * -5 + x2 * -5 + 3)
    let out = sigmoid(h1 * 7 + h2 * 7 - 3)
    return out > 0.5 ? 1 : 0
}
func sigmoid(_ x: Double) -> Double {
    1.0 / (1.0 + exp(-x))
}

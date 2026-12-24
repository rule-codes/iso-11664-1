import ISO_11664_1
import ISO_9899
import Testing

enum `ISO.11664.1.Observer Tests` {}

extension `ISO.11664.1.Observer Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ISO.11664.1.Observer Tests`.Test.Unit {

    static let range = (0...47_000).map { 360 + Double($0) / 100 }

    @Test
    func `the standard observer's luminosity at 555 nanometres is about 1`() {
        let observer = ISO.`11664`.`1`.Observer.analytic
        #expect(abs(observer.values(at: 555).y - 1) < 0.01)
    }

    @Test
    func `the luminous efficiency function peaks near 555 nanometres at about 1`() {
        let observer = ISO.`11664`.`1`.Observer.analytic
        let peak = Self.range.max { observer.values(at: $0).y < observer.values(at: $1).y }!
        #expect((553...556).contains(peak))
        #expect(abs(observer.values(at: peak).y - 1) < 0.005)
    }

    @Test
    func `the colour-matching functions are never negative over the standard's range`() {
        let observer = ISO.`11664`.`1`.Observer.analytic
        for wavelength in Self.range {
            let matching = observer.values(at: wavelength)
            #expect(matching.x >= 0 && matching.y >= 0 && matching.z >= 0, "at \(wavelength) nm")
        }
    }

    @Test
    func `the fit is the multi-lobe formula as written in the paper, bit for bit`() {
        func lobe(_ wavelength: Double, _ mean: Double, _ below: Double, _ above: Double) -> Double {
            let t = (wavelength - mean) / (wavelength < mean ? below : above)
            return ISO.`9899`.Math.exp(-0.5 * t * t)
        }
        func reference(_ w: Double) -> (Double, Double, Double) {
            (
                1.056 * lobe(w, 599.8, 37.9, 31.0) + 0.362 * lobe(w, 442.0, 16.0, 26.7)
                    - 0.065 * lobe(w, 501.1, 20.4, 26.2),
                0.821 * lobe(w, 568.8, 46.9, 40.5) + 0.286 * lobe(w, 530.9, 16.3, 31.1),
                1.217 * lobe(w, 437.0, 11.8, 36.0) + 0.681 * lobe(w, 459.0, 26.0, 13.8)
            )
        }
        let midpoints: [Double] = (2...32).flatMap { (count: Int) -> [Double] in
            (0..<count).map { (index: Int) -> Double in
                let offset: Double = Double(index) + 0.5
                return 400 + 300 * offset / Double(count)
            }
        }
        let whole: [Double] = (360...830).map(Double.init)
        for wavelength in midpoints + whole {
            let matching = ISO.`11664`.`1`.Observer.analytic.values(at: wavelength)
            let expected: (Double, Double, Double) = reference(wavelength)
            let agrees: Bool = matching.x == expected.0 && matching.y == expected.1 && matching.z == expected.2
            #expect(agrees)
        }
    }
}

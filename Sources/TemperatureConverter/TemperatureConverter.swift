
import Foundation

public struct TemperatureConverter {

    public static func toCelsius(kelvin: Double?) -> Double? {
        guard let kelvin,
              kelvin.isFinite,
              (0...350).contains(kelvin) else {
            return nil
        }

        return kelvin - 273.15
    }

    public static func toFahrenheit(kelvin: Double?) -> Double? {
        guard let kelvin,
              kelvin.isFinite,
              (0...350).contains(kelvin) else {
            return nil
        }

        return (kelvin * 9 / 5) - 459.67
    }
}

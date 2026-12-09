
import XCTest
@testable import TemperatureConverter

final class TemperatureConverterTests: XCTestCase {

    func testStandardTemperatureConversion() throws {
        let celsius = try XCTUnwrap(
            TemperatureConverter.toCelsius(kelvin: 300)
        )

        let fahrenheit = try XCTUnwrap(
            TemperatureConverter.toFahrenheit(kelvin: 300)
        )

        XCTAssertEqual(celsius, 26.85, accuracy: 0.01)
        XCTAssertEqual(fahrenheit, 80.33, accuracy: 0.01)
    }

    func testConversionConsistency() throws {
        let celsius = try XCTUnwrap(
            TemperatureConverter.toCelsius(kelvin: 300)
        )

        let fahrenheit = try XCTUnwrap(
            TemperatureConverter.toFahrenheit(kelvin: 300)
        )

        let calculatedFahrenheit = (celsius * 9 / 5) + 32

        XCTAssertEqual(
            fahrenheit,
            calculatedFahrenheit,
            accuracy: 0.01
        )
    }

    func testAbsoluteZeroConversion() throws {
        let celsius = try XCTUnwrap(
            TemperatureConverter.toCelsius(kelvin: 0)
        )

        let fahrenheit = try XCTUnwrap(
            TemperatureConverter.toFahrenheit(kelvin: 0)
        )

        XCTAssertEqual(celsius, -273.15, accuracy: 0.01)
        XCTAssertEqual(fahrenheit, -459.67, accuracy: 0.01)
    }

    func testMissingTemperatureData() {
        XCTAssertNil(TemperatureConverter.toCelsius(kelvin: nil))
        XCTAssertNil(TemperatureConverter.toFahrenheit(kelvin: nil))
    }

    func testNegativeTemperatureIsRejected() {
        XCTAssertNil(TemperatureConverter.toCelsius(kelvin: -1))
        XCTAssertNil(TemperatureConverter.toFahrenheit(kelvin: -1))
    }

    func testUnexpectedSensorSpikeIsRejected() {
        XCTAssertNil(TemperatureConverter.toCelsius(kelvin: 500))
        XCTAssertNil(TemperatureConverter.toFahrenheit(kelvin: 500))
    }

    func testNonFiniteSensorValueIsRejected() {
        XCTAssertNil(TemperatureConverter.toCelsius(kelvin: .nan))
        XCTAssertNil(TemperatureConverter.toFahrenheit(kelvin: .infinity))
    }
}

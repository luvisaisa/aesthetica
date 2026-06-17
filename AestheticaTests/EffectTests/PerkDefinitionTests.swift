import XCTest
@testable import AestheticaApp

final class PerkDefinitionTests: XCTestCase {
    func test_firstPlayablePerks_whenLoaded_haveSixDeterministicDefinitions() throws {
        let registry = try ContentRegistry.loadBundled()
        let perksById = Dictionary(uniqueKeysWithValues: registry.perks.map { ($0.id, $0) })

        XCTAssertEqual(registry.perks.count, 6)
        XCTAssertEqual(perksById["perk_bubble_lamp_star"]?.trigger, "startLevel")
        XCTAssertEqual(perksById["perk_bubble_lamp_star"]?.effect, "spawnSpecial")
        XCTAssertEqual(perksById["perk_glass_table_capture"]?.trigger, "beforeCaptureHit")
        XCTAssertEqual(perksById["perk_glass_table_capture"]?.effect, "captureHitBonus")
        XCTAssertEqual(perksById["perk_purple_sofa_combo"]?.trigger, "afterCascade")
        XCTAssertEqual(perksById["perk_purple_sofa_combo"]?.effect, "cascadeScoreBonus")
        XCTAssertEqual(perksById["perk_cd_stack_charge"]?.trigger, "afterSpecialActivated")
        XCTAssertEqual(perksById["perk_cd_stack_charge"]?.effect, "specialChargeBonus")
        XCTAssertEqual(perksById["perk_designer_bags_fragments"]?.trigger, "afterWinReward")
        XCTAssertEqual(perksById["perk_designer_bags_fragments"]?.effect, "fragmentBonus")
        XCTAssertEqual(perksById["perk_glitter_rug_chip"]?.trigger, "startLevel")
        XCTAssertEqual(perksById["perk_glitter_rug_chip"]?.effect, "blockerStartDamage")
    }

    func test_effectResolver_whenActiveItemsProvided_returnsMatchingPerks() throws {
        let registry = try ContentRegistry.loadBundled()

        let effects = EffectResolver().normalizedEffects(for: ["bubble_lamp", "glass_coffee_table"], registry: registry)

        XCTAssertEqual(effects.map(\.id), ["perk_bubble_lamp_star", "perk_glass_table_capture"])
    }
}

import AIDReportKit
import Foundation

extension Stat.StateModel {
    /// Builds the statistics report the export sheet turns into a PDF: Trio's store, the current
    /// basal profile and the settings in force now.
    @MainActor func makeAIDReport(_ definition: ReportDefinition) async throws -> TherapyReport {
        let settings = settingsManager.settings
        let options = ReportOptions(
            basalSchedule: BasalSchedule(trioProfile: await provider.basalProfile()),
            therapySettings: TherapySettingsSnapshot(
                trio: await provider.therapySettings(),
                settings: settings,
                preferences: settingsManager.preferences
            ),
            metadata: .trio(settings: settings, preferences: settingsManager.preferences, pumpName: provider.pumpName)
        )
        let source = TrioTherapyDataSource(displayUnit: settings.units == .mmolL ? .mmolL : .mgdL)
        do {
            return try await AIDReport.generate(definition, from: source, options: options)
        } catch {
            warning(.ui, "Building the statistics report failed", error: error)
            throw error
        }
    }
}

import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query(filter: #Predicate<QuitJourney> { $0.isActive }, sort: \QuitJourney.createdAt, order: .reverse)
    private var journeys: [QuitJourney]
    @State private var milestoneManager = MilestoneManager()
    @State private var showSOS = false
    @State private var showRelapse = false
    @Environment(\.modelContext) private var modelContext

    private var journey: QuitJourney? { journeys.first }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    if let journey {
                        timerSection(journey)
                        statsSection(journey)
                        nextMilestoneSection
                        dangerDaySection(journey)
                        packSection
                    } else {
                        noJourneyView
                    }
                }
                .padding()
            }
            .navigationTitle("QuitPact")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSOS = true
                    } label: {
                        Image(systemName: "bell.badge.fill")
                            .foregroundStyle(Color.sosRed)
                    }
                }
            }
            .sheet(isPresented: $showSOS) {
                CravingSOSView()
            }
            .sheet(isPresented: $showRelapse) {
                if let journey {
                    RelapseSupportView(journey: journey)
                }
            }
        }
    }

    private func timerSection(_ journey: QuitJourney) -> some View {
        VStack(spacing: 8) {
            Text("\(journey.daysSmokeFree)")
                .font(.system(size: 72, weight: .bold, design: .monospaced))
                .foregroundStyle(Color.quitGreen)

            Text("DAYS")
                .font(.title3.weight(.semibold))
                .foregroundStyle(.secondary)

            Text("\(journey.hoursSmokeFree)h \(journey.minutesSmokeFree)m smoke-free")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
    }

    private func statsSection(_ journey: QuitJourney) -> some View {
        HStack(spacing: 12) {
            StatCard(title: "Saved", value: journey.moneySaved.currencyFormatted, icon: "dollarsign.circle.fill", color: .quitGreen)
            StatCard(title: "Avoided", value: "\(journey.cigarettesAvoided)", icon: "nosign.app.fill", color: .orange)
        }
    }

    private var nextMilestoneSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Next Milestone")
                .font(.headline)

            if let next = milestoneManager.nextMilestone {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(next.displayName)
                            .font(.title3.weight(.semibold))
                        Text("\(milestoneManager.daysToNext) days to go")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text("\(Int(milestoneManager.progressToNext * 100))%")
                        .font(.title2.bold())
                        .foregroundStyle(Color.quitGreen)
                }
                ProgressBar(progress: milestoneManager.progressToNext)
            } else {
                Text("All milestones reached!")
                    .foregroundStyle(Color.quitGreen)
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private func dangerDaySection(_ journey: QuitJourney) -> some View {
        Group {
            if HealthCalculator.isDangerDay(daysSmokeFree: journey.daysSmokeFree) {
                VStack(alignment: .leading, spacing: 8) {
                    Label("Danger Day", systemImage: "exclamationmark.triangle.fill")
                        .font(.headline)
                        .foregroundStyle(Color.warningYellow)
                    Text("Day \(journey.daysSmokeFree) is historically hard. Your partners are on alert.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(Color.warningYellow.opacity(0.1), in: RoundedRectangle(cornerRadius: 16))
            }
        }
    }

    private var packSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your Pact")
                .font(.headline)

            HStack(spacing: 12) {
                PackMemberView(name: "You", days: journeys.first?.daysSmokeFree ?? 0, status: .good)
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private var noJourneyView: some View {
        VStack(spacing: 16) {
            Image(systemName: "plus.circle.fill")
                .font(.system(size: 48))
                .foregroundStyle(Color.quitGreen)
            Text("Start your quit journey")
                .font(.title2.bold())
            Text("Set up your quit profile to begin tracking")
                .foregroundStyle(.secondary)
        }
        .padding(.top, 100)
    }
}

private struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)
            Text(value)
                .font(.title2.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct PackMemberView: View {
    let name: String
    let days: Int
    let status: MemberStatus

    enum MemberStatus {
        case good, warning, danger
        var color: Color {
            switch self {
            case .good: return .quitGreen
            case .warning: return .warningYellow
            case .danger: return .sosRed
            }
        }
    }

    var body: some View {
        HStack {
            Circle()
                .fill(status.color)
                .frame(width: 10, height: 10)
            Text(name)
                .font(.subheadline.weight(.medium))
            Spacer()
            Text("\(days) days")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

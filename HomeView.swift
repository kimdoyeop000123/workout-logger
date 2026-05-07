import SwiftUI
import Charts

struct HomeView: View {
    @ObservedObject var viewModel: WorkoutViewModel
    @State private var selectedMetric: String = "세트"
    let metrics = ["세트", "볼륨"]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - 주간 목표 달성률
                    VStack(alignment: .leading, spacing: 8) {
                        Text("이번 주 목표")
                            .font(.headline)
                        HStack {
                            Text("\(viewModel.thisWeekWorkoutDays) / \(viewModel.weeklyGoal)회")
                                .font(.title2)
                                .bold()
                            Spacer()
                            Text("\(Int(viewModel.goalAchievementRate * 100))%")
                                .font(.title2)
                                .foregroundColor(.blue)
                        }
                        ProgressView(value: viewModel.goalAchievementRate)
                            .tint(.blue)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                    // MARK: - 지표 선택
                    Picker("지표", selection: $selectedMetric) {
                        ForEach(metrics, id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)

                    // MARK: - 주간 차트
                    VStack(alignment: .leading, spacing: 8) {
                        Text("이번 주 운동 현황")
                            .font(.headline)

                        Chart(viewModel.dailyStatsThisWeek()) { stat in
                            BarMark(
                                x: .value("날짜", stat.date.formatted("E")),
                                y: .value(selectedMetric, selectedMetric == "세트" ? stat.sets : stat.volume)
                            )
                            .foregroundStyle(.blue)
                        }
                        .frame(height: 200)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)

                    // MARK: - 이번 주 vs 저번 주 비교
                    VStack(alignment: .leading, spacing: 8) {
                        Text("저번 주 대비")
                            .font(.headline)
                        HStack {
                            VStack(alignment: .leading) {
                                Text("이번 주")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text(selectedMetric == "세트"
                                     ? "\(viewModel.thisWeekStat.sets) 세트"
                                     : "\(viewModel.thisWeekStat.volume) kg")
                                    .font(.title3)
                                    .bold()
                            }
                            Spacer()
                            Text(viewModel.thisWeekStat.diffText(
                                selectedMetric: selectedMetric,
                                prev: viewModel.lastWeekStat
                            ))
                            .font(.title3)
                            .bold()
                            .foregroundColor(
                                viewModel.thisWeekStat.diffText(
                                    selectedMetric: selectedMetric,
                                    prev: viewModel.lastWeekStat
                                ).hasPrefix("+") ? .green : .red
                            )
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding()
            }
            .navigationTitle("홈")
            .onAppear {
                viewModel.fetchRecords()
            }
        }
    }
}

import SwiftUI

struct WorkoutListView: View {
    @ObservedObject var viewModel: WorkoutViewModel
    @State private var showAddWorkout: Bool = false

    // 날짜별로 그룹화
    var groupedRecords: [(String, [WorkoutRecord])] {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy.MM.dd (E)"
        let grouped = Dictionary(grouping: viewModel.records) { record in
            formatter.string(from: record.date)
        }
        return grouped.sorted { $0.key > $1.key }
    }

    var body: some View {
        NavigationView {
            Group {
                if viewModel.records.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "dumbbell")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("아직 기록이 없어요")
                            .foregroundColor(.gray)
                        Text("운동을 등록해보세요!")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                } else {
                    List {
                        ForEach(groupedRecords, id: \.0) { date, records in
                            Section(header: Text(date)) {
                                ForEach(records) { record in
                                    WorkoutRowView(record: record)
                                }
                                .onDelete { indexSet in
                                    indexSet.forEach { viewModel.deleteRecord(records[$0]) }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("운동 기록")
            .navigationBarItems(
                trailing: Button(action: { showAddWorkout = true }) {
                    Image(systemName: "plus")
                }
            )
            .sheet(isPresented: $showAddWorkout) {
                AddWorkoutView(viewModel: viewModel)
            }
        }
    }
}

// MARK: - 운동 기록 행 뷰
struct WorkoutRowView: View {
    let record: WorkoutRecord

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(record.exerciseName)
                    .font(.headline)
                Text("\(record.sets)세트 × \(record.reps)회")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                Text("\(record.weight, specifier: "%.1f") kg")
                    .font(.subheadline)
                    .bold()
                Text("볼륨 \(record.totalVolume) kg")
                    .font(.caption)
                    .foregroundColor(.blue)
            }
        }
        .padding(.vertical, 4)
    }
}

import SwiftUI

struct AddWorkoutView: View {
    @ObservedObject var viewModel: WorkoutViewModel
    @Environment(\.dismiss) var dismiss

    @State private var date: Date = Date()
    @State private var exerciseName: String = ""
    @State private var sets: Int = 3
    @State private var reps: Int = 10
    @State private var weight: Double = 0.0

    let exerciseOptions = ["푸쉬업", "스쿼트", "데드리프트", "벤치프레스", "풀업", "런지", "직접입력"]
    @State private var selectedExercise: String = "푸쉬업"
    @State private var isCustomExercise: Bool = false

    var body: some View {
        NavigationView {
            Form {
                // MARK: - 날짜
                Section(header: Text("날짜")) {
                    DatePicker("날짜 선택", selection: $date, displayedComponents: .date)
                }

                // MARK: - 운동 종류
                Section(header: Text("운동 종류")) {
                    Picker("운동", selection: $selectedExercise) {
                        ForEach(exerciseOptions, id: \.self) { Text($0) }
                    }
                    if selectedExercise == "직접입력" {
                        TextField("운동 이름 입력", text: $exerciseName)
                    }
                }

                // MARK: - 세트 / 반복 / 중량
                Section(header: Text("운동 정보")) {
                    Stepper("세트 수: \(sets)", value: $sets, in: 1...20)
                    Stepper("반복 횟수: \(reps)", value: $reps, in: 1...100)
                    HStack {
                        Text("중량 (kg)")
                        Spacer()
                        TextField("0.0", value: $weight, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }
                }

                // MARK: - 저장 버튼
                Section {
                    Button(action: saveRecord) {
                        HStack {
                            Spacer()
                            Text("저장")
                                .bold()
                                .foregroundColor(.white)
                            Spacer()
                        }
                    }
                    .listRowBackground(Color.blue)
                }
            }
            .navigationTitle("운동 등록")
            .navigationBarItems(leading: Button("취소") { dismiss() })
        }
    }

    private func saveRecord() {
        let name = selectedExercise == "직접입력" ? exerciseName : selectedExercise
        guard !name.isEmpty else { return }

        let record = WorkoutRecord(
            date: date,
            exerciseName: name,
            sets: sets,
            reps: reps,
            weight: weight
        )
        viewModel.addRecord(record)
        dismiss()
    }
}

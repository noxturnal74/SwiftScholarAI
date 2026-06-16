import Foundation
import Combine

public class ScholarshipStore: ObservableObject {
    @Published public var scholarships: [Scholarship] = []
    @Published public var isLoading = false
    
    public init() {
        loadMockData()
    }
    
    public func loadMockData() {
        self.isLoading = true
        // Mocking async fetch
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.scholarships = [
                Scholarship(
                    title: "BCA Finance Scholarship Program",
                    provider: "BCA Finance",
                    amount: 5000000,
                    currency: "IDR",
                    deadline: Date().addingTimeInterval(86400 * 14),
                    isFullyFunded: false,
                    matchScore: 95,
                    description: "Scholarship program for undergraduate students in Indonesian universities with minimum GPA 3.0."
                ),
                Scholarship(
                    title: "Beasiswa Unggulan Kemendikbud 2026",
                    provider: "Kemendikbud Ristek",
                    amount: 12000000,
                    currency: "IDR",
                    deadline: Date().addingTimeInterval(86400 * 29),
                    isFullyFunded: true,
                    matchScore: 88,
                    description: "Highly competitive scholarship for master and doctoral students at Indonesian universities."
                ),
                Scholarship(
                    title: "DAAD Helmut Schmidt Scholarship 2027",
                    provider: "DAAD Germany",
                    amount: 1500,
                    currency: "EUR",
                    deadline: Date().addingTimeInterval(86400 * 60),
                    isFullyFunded: true,
                    matchScore: 92,
                    description: "Fully funded master’s scholarship for public policy and good governance in Germany."
                ),
                Scholarship(
                    title: "Stanford Knight Hennessy Scholarship 2027",
                    provider: "Stanford University",
                    amount: 85000,
                    currency: "USD",
                    deadline: Date().addingTimeInterval(86400 * 120),
                    isFullyFunded: true,
                    matchScore: 82,
                    description: "Fully funded graduate fellowship program for global leaders at Stanford University."
                )
            ]
            self.isLoading = false
        }
    }
}

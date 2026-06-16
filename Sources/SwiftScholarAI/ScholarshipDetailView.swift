import SwiftUI

@available(iOS 15.0, macOS 12.0, *)
public struct ScholarshipDetailView: View {
    public let scholarship: Scholarship
    
    public init(scholarship: Scholarship) {
        self.scholarship = scholarship
    }
    
    public var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header Panel
                VStack(alignment: .leading, spacing: 8) {
                    Text(scholarship.title)
                        .font(.title2)
                        .bold()
                    Text("Provided by \(scholarship.provider)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Label(scholarship.isFullyFunded ? "Fully Funded" : "Partial Funding", systemName: "dollarsign.circle.fill")
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(scholarship.isFullyFunded ? Color.green.opacity(0.2) : Color.orange.opacity(0.2))
                            .foregroundColor(scholarship.isFullyFunded ? .green : .orange)
                            .cornerRadius(6)
                        
                        Label("\(scholarship.matchScore)% Match Score", systemName: "checkmark.circle.fill")
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.blue.opacity(0.2))
                            .foregroundColor(.blue)
                            .cornerRadius(6)
                    }
                    .padding(.top, 4)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(16)
                
                // Details Section
                VStack(alignment: .leading, spacing: 12) {
                    Text("Description")
                        .font(.headline)
                    Text(scholarship.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Divider()
                        .padding(.vertical, 8)
                    
                    Text("Key Information")
                        .font(.headline)
                    
                    InfoRow(label: "Award Amount", value: "\(scholarship.currency) \(Int(scholarship.amount))")
                    InfoRow(label: "Application Deadline", value: scholarship.deadline.formatted(date: .long, time: .omitted))
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle("Details")
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }
}

@available(iOS 15.0, macOS 12.0, *)
struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .bold()
        }
        .font(.subheadline)
        .padding(.vertical, 4)
    }
}

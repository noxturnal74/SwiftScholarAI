import SwiftUI

@available(iOS 15.0, macOS 12.0, *)
public struct DashboardView: View {
    @StateObject private var store = ScholarshipStore()
    
    public init() {}
    
    public var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Welcome Header
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Good morning, Scholar! ??")
                            .font(.system(.title, design: .rounded))
                            .bold()
                        Text("Here is what is happening with your scholarship journey.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    
                    // Stats section
                    HStack(spacing: 12) {
                        StatCard(title: "Matched", value: "\(store.scholarships.count)", icon: "magnifyingglass", color: .blue)
                        StatCard(title: "Fully Funded", value: "\(store.scholarships.filter { $0.isFullyFunded }.count)", icon: "dollarsign.circle", color: .green)
                    }
                    .padding(.horizontal)
                    
                    // Main List Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recommended Opportunities")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        if store.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity, minHeight: 150)
                        } else {
                            ForEach(store.scholarships) { scholarship in
                                NavigationLink(destination: ScholarshipDetailView(scholarship: scholarship)) {
                                    ScholarshipRow(scholarship: scholarship)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                            .padding(.horizontal)
                        }
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("ScholarAI")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
        }
    }
}

@available(iOS 15.0, macOS 12.0, *)
struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.caption)
                    .bold()
                    .foregroundColor(.secondary)
                Spacer()
                Image(systemName: icon)
                    .foregroundColor(color)
            }
            Text(value)
                .font(.system(.title2, design: .rounded))
                .bold()
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}

@available(iOS 15.0, macOS 12.0, *)
struct ScholarshipRow: View {
    let scholarship: Scholarship
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(scholarship.title)
                    .font(.body)
                    .bold()
                Text(scholarship.provider)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                Text("\(scholarship.matchScore)% Match")
                    .font(.caption)
                    .bold()
                    .foregroundColor(scholarship.matchScore > 90 ? .green : .orange)
                if scholarship.isFullyFunded {
                    Text("Fully Funded")
                        .font(.system(size: 10))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.green.opacity(0.2))
                        .foregroundColor(.green)
                        .cornerRadius(4)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

import SwiftUI

struct HomeView: View {
    var body: some View {
        
        
        
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 20) {
                    MainSection()
                    PartyDetailSection()
                    MSMEDetailSection()
                    BalanceMethodSection()
                    CreditLimitSection()
                    BankDetailPlaceholder()
                }
                .padding()
            }

            PartyBottomActionBar()
        }
        .navigationTitle("Add Party")
        .navigationBarTitleDisplayMode(.inline)
    }
}

extension HomeView {
    struct FormSection<Content: View>: View {
        let title: String
        let content: Content

        init(title: String, @ViewBuilder content: () -> Content) {
            self.title = title
            self.content = content()
        }

        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                Text(title)
                    .font(.headline)

                content
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.4))
            )
        }
    }

    struct MainSection: View {
        @State private var name = ""
        @State private var alias = ""
        @State private var groupName = ""
        @State private var registerType = ""
        @State private var size = "Small"
        @FocusState private var isFocused: Bool
        
        
        var body: some View {
            let sizes = ["Reguler", "Unregistered", "Consumer"]
            FormSection(title: "Main") {
                HStack{
                    
                    FloatingLableTextField(title: "Account Name", text: $name)
                        
                }
            
                HStack{
                    FloatingLableTextField(title: "Alias", text: $alias)

                        
                
                }
                HStack{
                    FloatingLableTextField(title: "Group Name", text: $groupName)
                
                }
                HStack {
                    Text("Register Type")
                        .padding()
                        .frame(width: 140, height: 0, alignment: .leading)
                    Picker("", selection: $size) {
                        ForEach(sizes, id: \.self) { value in
                            Text(value).tag(value)
                        }
                    }
                    .pickerStyle(.menu)
                }
            }
        }
    }

    struct PartyDetailSection: View {
        @State private var city = ""
        @State private var pinCode = ""
        @State private var state = ""
        @State private var gstin = ""

        var body: some View {
            FormSection(title: "Party Detail") {
                
                FloatingLableTextField(title: "City", text: $city)
                FloatingLableTextField(title: "Pin Code", text: $pinCode)
                    .keyboardType(.numberPad)
                FloatingLableTextField(title: "State", text: $state)
                FloatingLableTextField(title: "GSTIN  No.", text: $gstin)
            }
        }
    }

    struct MSMEDetailSection: View {
        @State private var udyamNo = ""
        @State private var size = "Small"
        @State private var activity = ""

        let sizes = ["Micro", "Small", "Medium"]

        var body: some View {
            FormSection(title: "MSME Detail") {
                HStack {
                    TextField("Udyam No.", text: $udyamNo)

                    Picker("", selection: $size) {
                        ForEach(sizes, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.menu)
                }

                TextField("Activity", text: $activity)
            }
        }
    }

    struct BalanceMethodSection: View {
        @State private var openingBalance = ""
        @State private var isCredit = true

        var body: some View {
            FormSection(title: "Balance Method") {
                Text("Balance Only")
                    .font(.subheadline)
                    .foregroundColor(.gray)

                HStack {
                    TextField("0.00", text: $openingBalance)
                        .keyboardType(.decimalPad)

                    Picker("", selection: $isCredit) {
                        Text("CR").tag(true)
                        Text("DR").tag(false)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 120)
                }
            }
        }
    }

    struct CreditLimitSection: View {
        @State private var creditLimit = ""
        @State private var creditDays = ""

        var body: some View {
            FormSection(title: "Credit Limit") {
                HStack {
                    TextField("Credit Limit", text: $creditLimit)
                        .keyboardType(.numberPad)

                    TextField("Credit Days", text: $creditDays)
                        .keyboardType(.numberPad)
                }
            }
        }
    }

    struct BankDetailPlaceholder: View {
        var body: some View {
            FormSection(title: "*** Bank Detail") {
                Text("Tap to add bank details")
                    .foregroundColor(.blue)
            }
        }
    }

    struct PartyBottomActionBar: View {
        var body: some View {
            
        }
    }
}

#Preview {
    HomeView()
}

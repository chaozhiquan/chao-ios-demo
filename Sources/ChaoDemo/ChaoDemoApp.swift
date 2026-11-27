import SwiftUI

@main
struct ChaoDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var count = 0
    var body: some View {
        VStack(spacing: 20) {
            Text("潮之圈")
                .font(.largeTitle).bold()
                .foregroundColor(Color(red: 36.0/255.0, green: 107.0/255.0, blue: 253.0/255.0))
            Text("第一个 iOS 应用构建成功")
                .font(.headline)
            Text("这是在云端 Mac 上编译打包的测试应用")
                .font(.subheadline)
                .foregroundColor(.secondary)
            Button("点我试试：\(count)") { count += 1 }
                .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

import SwiftUI
import CoreImage
import CoreImage.CIFilterBuiltins

struct RoomAnalyzerView: View {
    let images = ["room1", "room2","room3", "room4","room5", "room6"] // Your image names
    @State private var selectedImage: String? = nil
    @State private var brightness: Double? = nil
    @State private var suggestion: String = ""
    
    let columns = [GridItem(.adaptive(minimum: 70), spacing: 16)]
    
    var body: some View {
        VStack {
            // Top: Large preview of selected image
            if let selected = selectedImage {
                Image(selected)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .cornerRadius(16)
                    .shadow(radius: 6)
                    .padding()
                
                if let brightness = brightness {
                    Text("Brightness: \(String(format: "%.2f", brightness))")
                        .font(.headline)
                        .foregroundColor(.blue)
                        .padding(.top, 4)
                    Text(suggestion)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.top, 2)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            } else {
                Text("Select an image below to analyze brightness")
                    .foregroundColor(.gray)
                    .padding()
            }
            
            Spacer()
            
            // Camera roll with wrap
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(images, id: \.self) { imageName in
                        Image(imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 70, height: 70)
                            .clipped()
                            .cornerRadius(12)
                            .shadow(radius: 3)
                            .scaleEffect(selectedImage == imageName ? 1.2 : 1.0)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(selectedImage == imageName ? Color.blue : Color.clear, lineWidth: 3)
                            )
                            .onTapGesture {
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                                    selectedImage = imageName
                                    calculateBrightness(for: imageName)
                                }
                            }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Room Analyzer")
        .background(Color(.systemGray6).ignoresSafeArea())
    }
    
    func calculateBrightness(for imageName: String) {
        guard let uiImage = UIImage(named: imageName),
              let ciImage = CIImage(image: uiImage) else { return }
        
        let context = CIContext()
        let filter = CIFilter.areaAverage()
        filter.inputImage = ciImage
        filter.extent = ciImage.extent
        
        guard let outputImage = filter.outputImage,
              let bitmap = context.createCGImage(outputImage, from: outputImage.extent) else { return }
        
        let rawData = CFDataGetBytePtr(bitmap.dataProvider!.data)
        let r = Double(rawData![0])
        let g = Double(rawData![1])
        let b = Double(rawData![2])
        let brightnessValue = (r + g + b) / (3 * 255)
        
        brightness = brightnessValue
        
        // Sleep-focused suggestions
        suggestion = brightnessValue > 0.6
            ? "Room is bright. For better sleep, consider dimming lights or closing blinds."
            : brightnessValue < 0.3
                ? "Room is dark, which is ideal for sleep."
                : "Room lighting is moderate — good for sleep."
    }

}

#Preview {
    RoomAnalyzerView()
}

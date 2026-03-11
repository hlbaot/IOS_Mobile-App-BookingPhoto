import Foundation

@MainActor
final class FeedbackViewModel {

    // MARK: - State

    // Callback để UI bind và render lại khi state đổi.
    var onStateChange: (() -> Void)?

    // Lưu lỗi để UI hiện thông báo.
    private(set) var errMess: String? {
        didSet { onStateChange?() }
    }

    // Loading khi đang gọi API get hoặc submit.
    private(set) var isLoading: Bool = false {
        didSet { onStateChange?() }
    }

    // Số sao user đang chọn.
    private(set) var selectedRating: Int = 0 {
        didSet { onStateChange?() }
    }

    // MARK: - Dependencies

    // Service gọi API gửi feedback.
    private let submitFeedbackService: SubmitFeedBackService

    // MARK: - Init

    // Inject service để ViewModel gọi API.
    init(
        submitFeedbackService: SubmitFeedBackService = SubmitFeedBackService()
    ) {
        self.submitFeedbackService = submitFeedbackService
    }

    // MARK: - Actions

    // Cập nhật số sao đang chọn.
    func updateRating(_ rating: Int) {
        selectedRating = rating
    }

    // Gửi form feedback lên API.
    func submitFeedback(req: formFeedback) async -> Bool {
        isLoading = true
        errMess = nil

        do {
            // Gọi API submit feedback.
            try await submitFeedbackService.API_SubmitFeedback( req: req)
            isLoading = false
            return true
        } catch {
            errMess = error.localizedDescription
            print("❌ Submit feedback error: \(error)")
            isLoading = false
            return false
        }
    }
}

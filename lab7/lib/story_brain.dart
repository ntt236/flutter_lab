// lib/story_brain.dart
import 'story.dart';

class StoryBrain {
  // Biến lưu trạng thái câu chuyện hiện tại đang ở đâu
  int _storyNumber = 0;

  // Dữ liệu cốt truyện (Được sinh ra dựa trên Prompt Engineering)
  final List<Story> _storyData = [
    // Story 0
    Story(
      storyTitle:
          'Bạn thức dậy trên một bãi biển hoang vắng. Bạn thấy một lối mòn đi vào rừng và một vách đá cao.',
      choice1: 'Đi theo lối mòn vào rừng.',
      choice2: 'Trèo lên vách đá để quan sát.',
    ),
    // Story 1
    Story(
      storyTitle:
          'Vách đá quá trơn trượt, bạn bị ngã và gãy chân. Trò chơi kết thúc.',
      choice1: 'Chơi lại',
      choice2: '',
    ),
    // Story 2
    Story(
      storyTitle:
          'Vào sâu trong rừng, bạn tìm thấy một ngôi nhà hoang và một hang động tối tăm.',
      choice1: 'Bước vào khám phá ngôi nhà.',
      choice2: 'Chui vào hang động.',
    ),
    // Story 3
    Story(
      storyTitle:
          'Tuyệt vời! Ngôi nhà có đài phát thanh. Bạn đã gọi được cứu hộ và sống sót trở về.',
      choice1: 'Chơi lại',
      choice2: '',
    ),
    // Story 4
    Story(
      storyTitle:
          'Hang động là tổ của một con gấu khổng lồ. Bạn đã trở thành bữa tối của nó. Trò chơi kết thúc.',
      choice1: 'Chơi lại',
      choice2: '',
    ),
  ];

  // Trả về nội dung truyện hiện tại
  String getStory() {
    return _storyData[_storyNumber].storyTitle;
  }

  // Trả về nội dung nút lựa chọn 1
  String getChoice1() {
    return _storyData[_storyNumber].choice1;
  }

  // Trả về nội dung nút lựa chọn 2
  String getChoice2() {
    return _storyData[_storyNumber].choice2;
  }

  // Thuật toán chuyển hướng cốt truyện (Cây quyết định)
  void nextStory(int choiceNumber) {
    // Nếu đang ở Story 0
    if (_storyNumber == 0 && choiceNumber == 1) {
      _storyNumber = 2; // Đi vào rừng
    } else if (_storyNumber == 0 && choiceNumber == 2) {
      _storyNumber = 1; // Trèo vách đá ngã chết
    }
    // Nếu đang ở Story 2
    else if (_storyNumber == 2 && choiceNumber == 1) {
      _storyNumber = 3; // Vào nhà được cứu
    } else if (_storyNumber == 2 && choiceNumber == 2) {
      _storyNumber = 4; // Vào hang gặp gấu
    }
    // Nếu đã ở các kết thúc (Story 1, 3, 4) thì reset game
    else if (_storyNumber == 1 || _storyNumber == 3 || _storyNumber == 4) {
      restart();
    }
  }

  // Reset về ban đầu
  void restart() {
    _storyNumber = 0;
  }

  // Hàm kiểm tra xem nút Choice 2 có cần hiển thị hay không
  // (Ở màn hình kết thúc, ta chỉ cần 1 nút "Chơi lại")
  bool buttonShouldBeVisible() {
    if (_storyNumber == 0 || _storyNumber == 2) {
      return true;
    } else {
      return false;
    }
  }
}

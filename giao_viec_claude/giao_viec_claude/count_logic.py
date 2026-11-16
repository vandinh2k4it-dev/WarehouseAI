"""Logic đếm thùng cho cấu hình A-D (Thuật toán 3.1 bản mở rộng).
Dùng chung cho backend và script thực nghiệm. Không phụ thuộc ultralytics."""
import math
from dataclasses import dataclass, field

MAX_AREA_RATIO = 0.65  # công thức (3.8)


def keep_box(x1, y1, x2, y2, W, H, ratio=MAX_AREA_RATIO):
    """Công thức (3.8): giữ khung khi diện tích không vượt 65% diện tích ảnh."""
    return ((x2 - x1) * (y2 - y1)) / (W * H) <= ratio


def l_min(fps, factor=0.5):
    """Công thức (3.9): L_min = ceil(0,5 * fps)."""
    return max(1, math.ceil(factor * fps))


@dataclass
class TrackStat:
    n_frames: int = 0
    y_min: float = float("inf")
    y_max: float = float("-inf")
    x_min: float = float("inf")
    x_max: float = float("-inf")


@dataclass
class Counter:
    W: int
    H: int
    fps: float
    line_axis: str = "y"      # "y": vạch ngang (vật di chuyển dọc); "x": vạch dọc
    line_frac: float = 0.5    # vị trí vạch theo tỉ lệ kích thước ảnh
    stats: dict = field(default_factory=dict)

    def update(self, ids, boxes):
        """ids: danh sách id; boxes: danh sách (x1,y1,x2,y2) cùng thứ tự.
        Mỗi khung hình gọi một lần, sau bộ lọc (3.8) và ByteTrack."""
        for i, (x1, y1, x2, y2) in zip(ids, boxes):
            if i is None:
                continue
            s = self.stats.setdefault(int(i), TrackStat())
            s.n_frames += 1
            cy, cx = (y1 + y2) / 2, (x1 + x2) / 2
            s.y_min, s.y_max = min(s.y_min, cy), max(s.y_max, cy)
            s.x_min, s.x_max = min(s.x_min, cx), max(s.x_max, cx)

    def _crossed(self, s):
        """Công thức (3.10): tâm đường theo dõi đi qua vạch (có mặt ở cả hai phía)."""
        if self.line_axis == "y":
            y0 = self.line_frac * self.H
            return s.y_min < y0 <= s.y_max
        x0 = self.line_frac * self.W
        return s.x_min < x0 <= s.x_max

    def result(self, config):
        """A,B: số id khác nhau. C: id tồn tại >= L_min khung. D: C và đi qua vạch."""
        lm = l_min(self.fps)
        st = self.stats.values()
        if config in ("A", "B"):
            return len(self.stats)
        if config == "C":
            return sum(1 for s in st if s.n_frames >= lm)
        if config == "D":
            return sum(1 for s in st if s.n_frames >= lm and self._crossed(s))
        raise ValueError(config)

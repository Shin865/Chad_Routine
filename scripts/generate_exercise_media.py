"""Generator ilustrasi posisi latihan (CC0 1.0 - Ilustrasi internal proyek Chad_Routine).
Menghasilkan gambar PNG terkompresi 640x480 px dengan kontras tinggi untuk posisi awal & akhir.
"""
import os
from PIL import Image, ImageDraw, ImageFont

OUT_DIR = os.path.join("assets", "exercises")
os.makedirs(OUT_DIR, exist_ok=True)

W, H = 640, 480
BG = (248, 250, 252)       # Slate 50
CARD = (255, 255, 255)
BORDER = (203, 213, 225)
PRIMARY = (15, 118, 110)   # Teal 700
ACCENT = (220, 38, 38)     # Highlight otot target
DARK = (15, 23, 42)        # Slate 900
MUTED = (100, 116, 139)
FLOOR = (226, 232, 240)

def get_font(size):
    for name in ["arial.ttf", "DejaVuSans.ttf", "segoeui.ttf"]:
        try:
            return ImageFont.truetype(name, size)
        except Exception:
            pass
    return ImageFont.load_default()

FONT_TITLE = get_font(24)
FONT_SUB = get_font(16)
FONT_SMALL = get_font(14)

def draw_joint(draw, pt, r=8, color=PRIMARY):
    x, y = pt
    draw.ellipse((x - r, y - r, x + r, y + r), fill=color, outline=DARK, width=2)

def draw_limb(draw, p1, p2, width=10, color=DARK):
    draw.line([p1, p2], fill=color, width=width)

def draw_head(draw, pt, r=20):
    x, y = pt
    draw.ellipse((x - r, y - r, x + r, y + r), fill=(255, 255, 255), outline=DARK, width=4)

def draw_base(title, phase_label, muscle_label, cue):
    img = Image.new("RGB", (W, H), BG)
    draw = ImageDraw.Draw(img)
    # Card frame
    draw.rounded_rectangle((16, 16, W - 16, H - 16), radius=18, fill=CARD, outline=BORDER, width=2)
    # Header
    draw.rectangle((16, 16, W - 16, 76), fill=PRIMARY)
    draw.text((34, 28), title, fill=(255, 255, 255), font=FONT_TITLE)
    # Phase badge
    badge_color = (17, 94, 89) if "AWAL" in phase_label else (29, 78, 216)
    draw.rounded_rectangle((W - 190, 26, W - 32, 66), radius=10, fill=badge_color)
    draw.text((W - 174, 36), phase_label, fill=(255, 255, 255), font=FONT_SUB)
    # Floor line
    draw.line([(60, 380), (W - 60, 380)], fill=FLOOR, width=6)
    # Footer
    draw.text((34, 400), f"Otot Fokus: {muscle_label}", fill=ACCENT, font=FONT_SUB)
    draw.text((34, 426), cue, fill=MUTED, font=FONT_SMALL)
    return img, draw

def save_pose(filename, title, phase_label, muscle_label, cue, pose_fn):
    img, draw = draw_base(title, phase_label, muscle_label, cue)
    pose_fn(draw)
    path = os.path.join(OUT_DIR, filename)
    img.save(path, format="PNG", optimize=True, compress_level=9)

# Pose drawing functions
def pushup_start(d):
    # Plank high
    head, shoulder, hip, knee, ankle = (460, 220), (420, 245), (300, 285), (210, 320), (130, 360)
    hand = (420, 370)
    draw_limb(d, ankle, hip, 12); draw_limb(d, hip, shoulder, 14, ACCENT)
    draw_limb(d, shoulder, hand, 10)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle, hand]: draw_joint(d, p)

def pushup_end(d):
    head, shoulder, hip, knee, ankle = (460, 295), (420, 320), (300, 330), (210, 345), (130, 365)
    elbow, hand = (390, 340), (420, 370)
    draw_limb(d, ankle, hip, 12); draw_limb(d, hip, shoulder, 14, ACCENT)
    draw_limb(d, shoulder, elbow, 10); draw_limb(d, elbow, hand, 10)
    draw_head(d, head)
    for p in [shoulder, elbow, hand, hip, ankle]: draw_joint(d, p)

def squat_start(d):
    head, shoulder, hip, knee, ankle = (320, 125), (320, 165), (320, 250), (325, 315), (320, 375)
    hand = (360, 210)
    draw_limb(d, shoulder, hip, 14); draw_limb(d, hip, knee, 14, ACCENT); draw_limb(d, knee, ankle, 12)
    draw_limb(d, shoulder, hand, 9)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle]: draw_joint(d, p)

def squat_end(d):
    head, shoulder, hip, knee, ankle = (290, 185), (295, 225), (255, 295), (350, 295), (325, 375)
    hand = (375, 220)
    draw_limb(d, shoulder, hip, 14); draw_limb(d, hip, knee, 14, ACCENT); draw_limb(d, knee, ankle, 12)
    draw_limb(d, shoulder, hand, 9)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle]: draw_joint(d, p)

def plank_start(d):
    head, shoulder, elbow, hand, hip, ankle = (470, 285), (430, 300), (430, 365), (465, 370), (290, 310), (140, 360)
    draw_limb(d, ankle, hip, 12); draw_limb(d, hip, shoulder, 16, ACCENT)
    draw_limb(d, shoulder, elbow, 10); draw_limb(d, elbow, hand, 10)
    draw_head(d, head)
    for p in [shoulder, elbow, hip, ankle]: draw_joint(d, p)

def plank_end(d):
    plank_start(d)
    d.text((220, 230), "TAHAN GARIS LURUS 20-45 DETIK", fill=PRIMARY, font=FONT_SUB)

def row_start(d):
    head, shoulder, hip, knee, ankle = (380, 195), (345, 215), (260, 245), (275, 310), (260, 375)
    hand = (355, 320)
    draw_limb(d, ankle, knee, 12); draw_limb(d, knee, hip, 13); draw_limb(d, hip, shoulder, 15, ACCENT)
    draw_limb(d, shoulder, hand, 10)
    d.rectangle((335, 315, 375, 335), fill=PRIMARY) # dumbbell
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle, hand]: draw_joint(d, p)

def row_end(d):
    head, shoulder, hip, knee, ankle = (380, 195), (345, 215), (260, 245), (275, 310), (260, 375)
    elbow, hand = (300, 180), (335, 240)
    draw_limb(d, ankle, knee, 12); draw_limb(d, knee, hip, 13); draw_limb(d, hip, shoulder, 15, ACCENT)
    draw_limb(d, shoulder, elbow, 10); draw_limb(d, elbow, hand, 10)
    d.rectangle((315, 235, 355, 255), fill=PRIMARY)
    draw_head(d, head)
    for p in [shoulder, elbow, hand, hip, knee]: draw_joint(d, p)

def ohp_start(d):
    head, shoulder, hip, ankle = (320, 145), (320, 185), (320, 270), (320, 375)
    elbow, hand = (365, 200), (355, 155)
    draw_limb(d, ankle, hip, 12); draw_limb(d, hip, shoulder, 14)
    draw_limb(d, shoulder, elbow, 11, ACCENT); draw_limb(d, elbow, hand, 10)
    d.rectangle((338, 142, 372, 158), fill=PRIMARY)
    draw_head(d, head)
    for p in [shoulder, elbow, hand, hip, ankle]: draw_joint(d, p)

def ohp_end(d):
    head, shoulder, hip, ankle = (320, 145), (320, 185), (320, 270), (320, 375)
    hand = (335, 95)
    draw_limb(d, ankle, hip, 12); draw_limb(d, hip, shoulder, 14)
    draw_limb(d, shoulder, hand, 11, ACCENT)
    d.rectangle((318, 84, 352, 98), fill=PRIMARY)
    draw_head(d, head)
    for p in [shoulder, hand, hip, ankle]: draw_joint(d, p)

def rdl_start(d):
    head, shoulder, hip, knee, ankle = (320, 125), (320, 165), (320, 250), (322, 315), (320, 375)
    hand = (335, 260)
    draw_limb(d, ankle, knee, 12); draw_limb(d, knee, hip, 14, ACCENT); draw_limb(d, hip, shoulder, 14)
    draw_limb(d, shoulder, hand, 10)
    d.rectangle((320, 258, 355, 274), fill=PRIMARY)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle]: draw_joint(d, p)

def rdl_end(d):
    head, shoulder, hip, knee, ankle = (405, 195), (370, 210), (270, 245), (310, 315), (315, 375)
    hand = (370, 305)
    draw_limb(d, ankle, knee, 12); draw_limb(d, knee, hip, 14, ACCENT); draw_limb(d, hip, shoulder, 14)
    draw_limb(d, shoulder, hand, 10)
    d.rectangle((352, 302, 388, 318), fill=PRIMARY)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle]: draw_joint(d, p)

def lunge_start(d):
    head, shoulder, hip = (320, 125), (320, 165), (320, 250)
    f_knee, f_ankle, b_knee, b_ankle = (365, 315), (375, 375), (275, 315), (255, 375)
    draw_limb(d, hip, f_knee, 13, ACCENT); draw_limb(d, f_knee, f_ankle, 12)
    draw_limb(d, hip, b_knee, 12); draw_limb(d, b_knee, b_ankle, 11)
    draw_limb(d, hip, shoulder, 14)
    draw_head(d, head)
    for p in [shoulder, hip, f_knee, f_ankle, b_knee, b_ankle]: draw_joint(d, p)

def lunge_end(d):
    head, shoulder, hip = (320, 175), (320, 215), (320, 290)
    f_knee, f_ankle, b_knee, b_ankle = (390, 295), (390, 375), (265, 355), (230, 375)
    draw_limb(d, hip, f_knee, 14, ACCENT); draw_limb(d, f_knee, f_ankle, 12)
    draw_limb(d, hip, b_knee, 12); draw_limb(d, b_knee, b_ankle, 11)
    draw_limb(d, hip, shoulder, 14)
    draw_head(d, head)
    for p in [shoulder, hip, f_knee, f_ankle, b_knee]: draw_joint(d, p)

def curl_start(d):
    head, shoulder, hip, ankle = (320, 130), (320, 170), (320, 265), (320, 375)
    elbow, hand = (325, 225), (330, 280)
    draw_limb(d, ankle, hip, 12); draw_limb(d, hip, shoulder, 14)
    draw_limb(d, shoulder, elbow, 11, ACCENT); draw_limb(d, elbow, hand, 10)
    d.rectangle((318, 278, 344, 292), fill=PRIMARY)
    draw_head(d, head)
    for p in [shoulder, elbow, hand, hip]: draw_joint(d, p)

def curl_end(d):
    head, shoulder, hip, ankle = (320, 130), (320, 170), (320, 265), (320, 375)
    elbow, hand = (325, 225), (355, 175)
    draw_limb(d, ankle, hip, 12); draw_limb(d, hip, shoulder, 14)
    draw_limb(d, shoulder, elbow, 11, ACCENT); draw_limb(d, elbow, hand, 10, ACCENT)
    d.rectangle((345, 165, 370, 180), fill=PRIMARY)
    draw_head(d, head)
    for p in [shoulder, elbow, hand, hip]: draw_joint(d, p)

def tricep_start(d):
    d.rectangle((180, 275, 265, 375), fill=(226, 232, 240), outline=BORDER, width=2) # bench
    head, shoulder, hip, knee, ankle = (285, 175), (275, 215), (295, 290), (380, 295), (390, 375)
    hand = (255, 275)
    draw_limb(d, ankle, knee, 12); draw_limb(d, knee, hip, 13); draw_limb(d, hip, shoulder, 14)
    draw_limb(d, shoulder, hand, 11, ACCENT)
    draw_head(d, head)
    for p in [shoulder, hand, hip, knee]: draw_joint(d, p)

def tricep_end(d):
    d.rectangle((180, 275, 265, 375), fill=(226, 232, 240), outline=BORDER, width=2)
    head, shoulder, hip, knee, ankle = (295, 215), (285, 255), (305, 330), (385, 305), (395, 375)
    elbow, hand = (250, 245), (255, 275)
    draw_limb(d, ankle, knee, 12); draw_limb(d, knee, hip, 13); draw_limb(d, hip, shoulder, 14)
    draw_limb(d, shoulder, elbow, 11, ACCENT); draw_limb(d, elbow, hand, 11, ACCENT)
    draw_head(d, head)
    for p in [shoulder, elbow, hand, hip]: draw_joint(d, p)

def calf_start(d):
    head, shoulder, hip, knee, ankle, toe = (320, 125), (320, 165), (320, 250), (320, 315), (320, 372), (345, 375)
    draw_limb(d, shoulder, hip, 14); draw_limb(d, hip, knee, 13); draw_limb(d, knee, ankle, 13, ACCENT)
    draw_limb(d, ankle, toe, 10)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle]: draw_joint(d, p)

def calf_end(d):
    head, shoulder, hip, knee, ankle, toe = (320, 105), (320, 145), (320, 230), (320, 295), (320, 350), (345, 375)
    draw_limb(d, shoulder, hip, 14); draw_limb(d, hip, knee, 13); draw_limb(d, knee, ankle, 13, ACCENT)
    draw_limb(d, ankle, toe, 10, ACCENT)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle]: draw_joint(d, p)

def glute_start(d):
    head, shoulder, hip, knee, ankle = (160, 345), (205, 360), (305, 360), (370, 285), (410, 375)
    draw_limb(d, shoulder, hip, 15, ACCENT); draw_limb(d, hip, knee, 14); draw_limb(d, knee, ankle, 12)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle]: draw_joint(d, p)

def glute_end(d):
    head, shoulder, hip, knee, ankle = (160, 345), (205, 360), (315, 295), (375, 285), (410, 375)
    draw_limb(d, shoulder, hip, 15, ACCENT); draw_limb(d, hip, knee, 14, ACCENT); draw_limb(d, knee, ankle, 12)
    draw_head(d, head)
    for p in [shoulder, hip, knee, ankle]: draw_joint(d, p)

EXERCISES = [
    ("pushup_start.png", "Push-Up", "POSISI AWAL", "Dada, Bahu Depan, Triseps", "Tubuh lurus dari kepala hingga tumit, tangan selebar bahu.", pushup_start),
    ("pushup_end.png", "Push-Up", "POSISI AKHIR", "Dada, Bahu Depan, Triseps", "Turunkan dada terkontrol hingga siku ~45 derajat, lalu dorong naik.", pushup_end),
    ("squat_start.png", "Bodyweight Squat", "POSISI AWAL", "Kuadrisep, Glute", "Kaki selebar bahu, dada tegak, inti tubuh aktif.", squat_start),
    ("squat_end.png", "Bodyweight Squat", "POSISI AKHIR", "Kuadrisep, Glute", "Dorong pinggul ke belakang, lutut sejajar jari kaki, lalu berdiri.", squat_end),
    ("plank_start.png", "Forearm Plank", "POSISI AWAL", "Core / Perut, Bahu", "Lengan bawah menempel lantai, siku tepat di bawah bahu.", plank_start),
    ("plank_end.png", "Forearm Plank", "POSISI AKHIR", "Core / Perut, Bahu", "Jaga pinggul sejajar (tidak melengkung), bernapas teratur.", plank_end),
    ("row_start.png", "Dumbbell / Band Row", "POSISI AWAL", "Punggung (Lats & Mid-Back)", "Punggung netral condong ~45 derajat, lengan lurus ke bawah.", row_start),
    ("row_end.png", "Dumbbell / Band Row", "POSISI AKHIR", "Punggung (Lats & Mid-Back)", "Tarik siku ke arah pinggul, rapatkan belikat sejenak.", row_end),
    ("ohp_start.png", "Overhead Press", "POSISI AWAL", "Bahu (Deltoid), Triseps", "Beban di depan bahu, pergelangan tangan netral, core kencang.", ohp_start),
    ("ohp_end.png", "Overhead Press", "POSISI AKHIR", "Bahu (Deltoid), Triseps", "Dorong lurus ke atas kepala tanpa melengkungkan punggung bawah.", ohp_end),
    ("rdl_start.png", "Romanian Deadlift", "POSISI AWAL", "Hamstring, Glute, Punggung Bawah", "Berdiri tegak memegang beban di depan paha, lutut sedikit lentur.", rdl_start),
    ("rdl_end.png", "Romanian Deadlift", "POSISI AKHIR", "Hamstring, Glute", "Engsel pinggul ke belakang, punggung tetap lurus, rasakan regangan hamstring.", rdl_end),
    ("lunge_start.png", "Split Squat / Lunge", "POSISI AWAL", "Kuadrisep, Glute", "Satu kaki di depan, satu di belakang, badan tegak.", lunge_start),
    ("lunge_end.png", "Split Squat / Lunge", "POSISI AKHIR", "Kuadrisep, Glute", "Turunkan lutut belakang mendekati lantai, dorong naik lewat tumit depan.", lunge_end),
    ("curl_start.png", "Biceps Curl", "POSISI AWAL", "Biseps", "Siku menempel di sisi tubuh, telapak tangan menghadap depan.", curl_start),
    ("curl_end.png", "Biceps Curl", "POSISI AKHIR", "Biseps", "Tekuk siku naikkan beban terkontrol tanpa mengayun pinggang.", curl_end),
    ("tricep_start.png", "Bench / Chair Triceps Dip", "POSISI AWAL", "Triseps", "Tangan bertumpu di tepi kursi/bangku kokoh, bahu rileks ke bawah.", tricep_start),
    ("tricep_end.png", "Bench / Chair Triceps Dip", "POSISI AKHIR", "Triseps", "Tekuk siku ke belakang hingga ~90 derajat, dorong kembali ke atas.", tricep_end),
    ("calf_start.png", "Standing Calf Raise", "POSISI AWAL", "Betis (Gastrocnemius & Soleus)", "Berdiri tegak dengan ujung kaki stabil di lantai/undakan.", calf_start),
    ("calf_end.png", "Standing Calf Raise", "POSISI AKHIR", "Betis (Gastrocnemius & Soleus)", "Angkat tumit setinggi mungkin, tahan 1 detik, turunkan perlahan.", calf_end),
    ("glute_start.png", "Glute Bridge", "POSISI AWAL", "Glute, Hamstring", "Berbaring telentang, lutut ditekuk, telapak kaki menapak lantai.", glute_start),
    ("glute_end.png", "Glute Bridge", "POSISI AKHIR", "Glute, Hamstring", "Dorong pinggul ke atas lewat tumit hingga bahu-lutut segaris.", glute_end),
]

for args in EXERCISES:
    save_pose(*args)

print(f"Generated {len(EXERCISES)} compressed PNG assets in {OUT_DIR}")

# Modified for Linclip (a fork of Clipline) in 2026 - see NOTICE for the changes.
"""Erzeugt assets/icon.ico, icon.icns und icon.png – gleiches Design (Pinguin im Rückspul-Kreis) wie linclipLogo() in src/look.cpp."""
import math
import struct
import sys

from PySide6.QtCore import QBuffer, QByteArray, QIODevice, QPointF, QRectF, Qt
from PySide6.QtGui import QColor, QGuiApplication, QImage, QLinearGradient, QPainter, QPainterPath, QPen

app = QGuiApplication(sys.argv)


def penguin(p, recording):
    p.save()
    p.translate(50, 53); p.scale(1.28, 1.28); p.translate(-50, -53)
    p.setPen(Qt.NoPen)
    # Flossen (hinter dem Körper)
    p.setBrush(QColor("#1c1d26"))
    for sx in (-1, 1):
        p.save()
        p.translate(50 + sx * 12.5, 55)
        p.rotate(sx * 22)
        p.drawEllipse(QRectF(-3.2, -8, 6.4, 16))
        p.restore()
    # Füße
    p.setBrush(QColor("#ffb020"))
    p.drawEllipse(QRectF(41, 66.5, 8.5, 4.5))
    p.drawEllipse(QRectF(50.5, 66.5, 8.5, 4.5))
    # Körper: Kopf + Rumpf
    body = QPainterPath(); body.setFillRule(Qt.WindingFill)
    body.addEllipse(QPointF(50, 40.5), 10.5, 10)
    body.addEllipse(QPointF(50, 55), 13, 14)
    body = body.simplified()
    g = QLinearGradient(0, 30, 0, 70)
    g.setColorAt(0, QColor("#2a2b36"))
    g.setColorAt(1, QColor("#14151c"))
    p.setBrush(g)
    p.drawPath(body)
    # Bauch + Gesicht weiß
    p.setBrush(QColor("#ffffff"))
    face = QPainterPath(); face.setFillRule(Qt.WindingFill)
    face.addEllipse(QPointF(46.6, 41), 4.6, 5.2)
    face.addEllipse(QPointF(53.4, 41), 4.6, 5.2)
    face.addEllipse(QPointF(50, 57), 9, 11.2)
    p.drawPath(face.simplified().intersected(body))
    # Augen
    p.setBrush(QColor("#14151c"))
    p.drawEllipse(QPointF(47.2, 40.2), 1.7, 2.1)
    p.drawEllipse(QPointF(52.8, 40.2), 1.7, 2.1)
    # Schnabel
    p.setBrush(QColor("#ffb020"))
    b = QPainterPath()
    b.moveTo(45.8, 44.6)
    b.quadTo(50, 42.6, 54.2, 44.6)
    b.quadTo(50, 49.4, 45.8, 44.6)
    p.drawPath(b)
    if recording:
        p.setBrush(QColor("#ff2d55"))
        p.drawEllipse(QPointF(50, 58), 4.6, 4.6)
    p.restore()


def draw(size, recording=False, paused=False):
    im = QImage(size, size, QImage.Format_ARGB32)
    im.fill(Qt.transparent)
    p = QPainter(im)
    p.setRenderHint(QPainter.Antialiasing)
    p.scale(size / 100.0, size / 100.0)
    g = QLinearGradient(0, 0, 100, 100)
    if paused:
        g.setColorAt(0, QColor("#8b90a0")); g.setColorAt(1, QColor("#565b6b"))
    else:
        g.setColorAt(0, QColor("#ff5f6d")); g.setColorAt(1, QColor("#8b5cf6"))
    p.setPen(Qt.NoPen)
    p.setBrush(g)
    p.drawRoundedRect(QRectF(4, 4, 92, 92), 24, 24)
    gl = QLinearGradient(0, 4, 0, 50)
    gl.setColorAt(0, QColor(255, 255, 255, 60)); gl.setColorAt(1, QColor(255, 255, 255, 0))
    p.setBrush(gl)
    p.drawRoundedRect(QRectF(4, 4, 92, 46), 24, 24)
    # Rückspul-Kreis wie im Original, etwas größer, damit der Pinguin Platz hat
    R = 31
    p.setPen(QPen(Qt.white, 7.5, Qt.SolidLine, Qt.RoundCap, Qt.RoundJoin))
    p.setBrush(Qt.NoBrush)
    p.drawArc(QRectF(50 - R, 50 - R, 2 * R, 2 * R), 120 * 16, 290 * 16)
    a = math.radians(120)
    px, py = 50 + R * math.cos(a), 50 - R * math.sin(a)
    dx, dy = math.sin(a), math.cos(a)
    nx, ny = math.cos(a), -math.sin(a)
    p.setPen(Qt.NoPen)
    p.setBrush(Qt.white)
    h = QPainterPath()
    h.moveTo(px + dx * 12, py + dy * 12)
    h.lineTo(px + nx * 9.5 - dx * 3, py + ny * 9.5 - dy * 3)
    h.lineTo(px - nx * 9.5 - dx * 3, py - ny * 9.5 - dy * 3)
    h.closeSubpath()
    p.drawPath(h)
    penguin(p, recording)
    p.end()
    return im


def png(im):
    ba = QByteArray()
    buf = QBuffer(ba)
    buf.open(QIODevice.WriteOnly)
    im.save(buf, "PNG")
    return bytes(ba)


sizes = [16, 24, 32, 48, 64, 128, 256]
data = [png(draw(s)) for s in sizes]
ico = struct.pack("<HHH", 0, 1, len(sizes))
off = 6 + 16 * len(sizes)
for s, d in zip(sizes, data):
    ico += struct.pack("<BBBBHHII", s % 256, s % 256, 0, 0, 1, 32, len(d), off)
    off += len(d)
open("assets/icon.ico", "wb").write(ico + b"".join(data))
draw(256).save("assets/icon.png")
chunks = b""
for tag, sz in ((b"ic07", 128), (b"ic08", 256), (b"ic09", 512), (b"ic10", 1024)):
    d = png(draw(sz))
    chunks += tag + struct.pack(">I", len(d) + 8) + d
open("assets/icon.icns", "wb").write(b"icns" + struct.pack(">I", len(chunks) + 8) + chunks)
print("ok")

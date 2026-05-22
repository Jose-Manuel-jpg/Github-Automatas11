import tkinter as tk
import random

# Ventana principal
root = tk.Tk()
root.attributes("-fullscreen", True)
root.configure(bg="blue", cursor="none")

# Canvas a pantalla completa
canvas = tk.Canvas(root, bg="blue", highlightthickness=0)
canvas.pack(fill="both", expand=True)

root.update()  # asegurar tamaños reales

SCREEN_W = canvas.winfo_width()
SCREEN_H = canvas.winfo_height()

# Cargar imagen
imagen = tk.PhotoImage(file="logo2.png")

# Crear imagen en el canvas
img = canvas.create_image(
    SCREEN_W // 2,
    SCREEN_H // 2,
    image=imagen
)

# Velocidad
dx, dy = 6, 6
salida_activa = False
inactivo = True  # 👈 estado inactivo

# Colores disponibles
colores = ["blue", "red", "green", "purple", "black", "orange", "cyan", "pink"]

def cambiar_color():
    color = random.choice(colores)
    root.configure(bg=color)
    canvas.configure(bg=color)

def activar_movimiento():
    global inactivo
    inactivo = False  # 👈 se desactiva el estado inactivo

def mover():
    global dx, dy

    if not inactivo:  # 👈 solo se mueve si ya no está inactivo
        canvas.move(img, dx, dy)
        x1, y1, x2, y2 = canvas.bbox(img)

        # Rebote en lados izquierdo y derecho
        if x1 <= 0 or x2 >= SCREEN_W:
            dx = -dx
            cambiar_color()

        # Rebote arriba y abajo
        if y1 <= 0 or y2 >= SCREEN_H:
            dy = -dy
            cambiar_color()

    root.after(30, mover)

def activar_salida():
    global salida_activa
    salida_activa = True

def cerrar(event):
    if salida_activa:
        root.destroy()

# ⏱ 6 segundos inactivo
root.after(6000, activar_movimiento)

# ⏱ 2 segundos para permitir salida
root.after(2000, activar_salida)

root.bind("<Motion>", cerrar)


mover()
root.mainloop()

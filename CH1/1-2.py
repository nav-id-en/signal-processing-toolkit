import numpy as np
import matplotlib.pyplot as plt
from matplotlib.animation import FuncAnimation

def next_gen(A):
    row, column = A.shape
    A_extend = np.zeros((row + 2, column + 2), dtype=int)
    A_extend[1:row + 1, 1:column + 1] = A

    B = np.zeros((row + 2, column + 2), dtype=int)

    for i in range(1, row + 1):
        for j in range(1, column + 1):
            alive = 0
            for l in range(-1, 2):
                for k in range(-1, 2):
                    if l == 0 and k == 0:
                        continue
                    if A_extend[i + l, j + k] == 1:
                        alive += 1
            if (A_extend[i, j] == 1 and alive in (0, 1, 4, 5, 6, 7, 8)) or (A_extend[i, j] == 0 and alive == 3):
                B[i, j] = 1
    C = A_extend ^ B
    return C[1:row + 1, 1:column + 1]


size = (30, 30)
initial_state = np.random.choice([0, 1], size=size, p=[0.8, 0.2])

fig, ax = plt.subplots()
img = ax.imshow(initial_state, cmap='binary')

def update(frame):
    global initial_state
    initial_state = next_gen(initial_state)
    img.set_array(initial_state)
    return img,

ani = FuncAnimation(fig, update, frames=100, interval=200, blit=True)

plt.title("Conway's Game of Life")
plt.axis('off')
plt.show()



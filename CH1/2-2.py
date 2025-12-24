import numpy as np
import matplotlib.pyplot as plt
from scipy.signal import convolve2d
from PIL import Image

def process_image(image_path, kernel):
    image = Image.open(image_path).convert('L')
    image = np.array(image, dtype=np.float64)
    image = 2*(np.round(image/255))-1
    convolved_image = convolve2d(image, kernel, mode='same', boundary='fill', fillvalue=0)

    return convolved_image

image_path = 'findsmiley.jpg'
image = Image.open(image_path).convert('L')
image = np.array(image, dtype=np.float64)

kernel = np.array([[-1, -1, -1, -1, -1, -1, -1],
                   [-1, 1, 1, 1, 1, 1, -1],
                   [-1, 1, -1, 1, -1, 1, -1],
                   [-1, 1, 1, -1, 1, 1, -1],
                   [-1, 1, 1, 1, 1, 1, -1],
                   [-1, 1, -1, -1, -1, 1, -1],
                   [-1, 1, 1, 1, 1, 1, -1],
                   [-1, -1, -1, -1, -1, -1, -1]])
kernel = kernel * (-1)

processed_image = process_image(image_path, kernel)
processed_image = (processed_image+1)*(255/2)
imax, jmax = np.unravel_index(np.argmax(processed_image), processed_image.shape)
print(imax, jmax)
print(processed_image[imax][jmax]/255)


plt.figure(figsize=(8, 5))
plt.imshow(image[imax-5:imax+5, jmax-5:jmax+5], cmap='gray')

plt.title('zoomed image')
plt.axis('off')
plt.show()

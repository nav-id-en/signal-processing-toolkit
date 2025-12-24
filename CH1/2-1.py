import numpy as np
import matplotlib.pyplot as plt
from scipy.signal import convolve2d
from PIL import Image


def process_image(image_path, kernel):

    image = Image.open(image_path).convert('L')
    image = np.array(image, dtype=np.float64)

    h, w = image.shape
    resized_image = np.zeros((h * 3, w * 3), dtype=image.dtype)

    resized_image[::3, ::3] = image

    convolved_image = convolve2d(resized_image, kernel, mode='same', boundary='fill', fillvalue=0)

    return convolved_image


# Example usage
image_path = 'zebra.jpg'  # Change this to your image path

kernel = np.array([[1/3 , 0 , 1/3 , 0 , 1/3],
                   [0 , 2/3 , 2/3 , 2/3 , 0],
                   [1/3 , 2/3, 1, 2/3, 1/3],
                   [0, 2/3 , 2/3, 2/3 , 0],
                  [1/3, 0 , 1/3 , 0 , 1/3]])  # Example kernel (Laplacian)
#kernel = np.array([[0 , 0 , 0 , 0 , 0],
  #                 [0 , 0 , 0 , 0 , 0],
     #              [0 , 0, 1, 0, 0],
     #              [0, 0 , 0, 0 , 0],
      #             [0, 0 , 0 , 0 , 0]])  # Example kernel (Laplacian)

processed_image = process_image(image_path, kernel)

# Plot the processed image
plt.figure(figsize=(8, 5))
plt.imshow(processed_image, cmap='gray')
plt.title('Processed Image')
plt.axis('off')
plt.show()
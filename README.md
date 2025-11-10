# Homework: Generación de Embeddings con Sentence-Transformers

## Objetivo

En este ejercicio, aprenderás a generar embeddings de texto utilizando la librería local `sentence-transformers`. El objetivo es comprender el flujo de trabajo para convertir textos en vectores numéricos que representen sus características semánticas.

## Requisitos

- Python 3.7+
- pip

## Instalación

```bash
python3 -m venv venv
source venv/bin/activate
pip install sentence-transformers numpy
```

## Descripción del ejercicio

1. Crea un archivo `sentences.txt` con varias oraciones, una por línea.
2. Implementa el script `embed.py` que:
   - Carga las oraciones de `sentences.txt`.
   - Utiliza un modelo de `sentence-transformers` para generar embeddings.
   - Guarda los embeddings en un archivo `embeddings.npy`.
3. Ejecuta el script y verifica el resultado.

### Ejemplo de código (embed.py)

```python
from sentence_transformers import SentenceTransformer
import numpy as np

def main(input_path: str, output_path: str):
    model = SentenceTransformer('all-MiniLM-L6-v2')
    with open(input_path, 'r', encoding='utf-8') as f:
        sentences = [line.strip() for line in f if line.strip()]
    embeddings = model.encode(sentences)
    np.save(output_path, embeddings)
    print(f'Embeddings generados y guardados en {output_path}')

if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description='Genera embeddings para oraciones.')
    parser.add_argument('--input', type=str, default='sentences.txt', help='Archivo de oraciones')
    parser.add_argument('--output', type=str, default='embeddings.npy', help='Archivo de salida de embeddings')
    args = parser.parse_args()
    main(args.input, args.output)
```

## Uso

```bash
python embed.py --input sentences.txt --output embeddings.npy
```

## Ejemplo de ejecución y output esperado

Dado un `sentences.txt` como:

```
Hola, ¿cómo estás?
Este es un ejemplo de oración.
Machine learning es fascinante.
```

La ejecución debería mostrar:

```
Embeddings generados y guardados en embeddings.npy
```

Y el archivo `embeddings.npy` contendrá un array de forma `(3, 384)` (dependiendo del modelo usado).

## Validación

Para validar tu solución puedes:

- Verificar que `embeddings.npy` existe y su shape coincide con `(N, D)`, donde `N` es el número de oraciones y `D` la dimensión del embedding (por ejemplo, 384).
- Cargar el archivo y comprobar que los valores no son todos ceros:

```python
import numpy as np
emb = np.load('embeddings.npy')
assert emb.shape[0] > 0 and emb.shape[1] > 0
assert not np.all(emb == 0), 'Los embeddings no deben ser todos ceros'
print('Validación exitosa: embeddings generados correctamente.')
```

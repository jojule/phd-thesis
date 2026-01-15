# Coding of Wavelet-Transformed Images

PhD dissertation by Joonas Lehtinen, defended at the University of Turku, Finland in 2005.

## Abstract

This thesis studies quantization and modeling of wavelet-transformed natural images for lossy image compression. Topics covered include:

- Variable quality image compression methods
- Distortion-based quantization criteria
- Context-based coefficient prediction
- Vector quantization of property vectors for probability distribution modeling
- Self-adaptive genetic algorithms for codebook optimization
- Parallelization of optimization algorithms

## Pre-built PDF

The compiled dissertation is available as `Joonas_Lehtinen__Coding_of_Wavelet-Transformed_Images.pdf`.

## Building from Source

### Requirements

- make
- pdfLaTeX
- BibTeX
- Ghostscript (gs)

### Build

```
make
```

This produces `book.pdf`.

### Clean

```
make clean
```

## License

Copyright 2005 Joonas Lehtinen. All rights reserved.

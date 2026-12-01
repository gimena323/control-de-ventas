type Rgb = {
    r: number;
    g: number;
    b: number;
};

type Hsl = {
    h: number;
    s: number;
    l: number;
};

type ColorOption = {
    id: number;
    codigo_hex: string | null;
};

function hexToRgb(hex: string): Rgb | null {
    const normalized = hex.trim().replace('#', '');

    if (![3, 6].includes(normalized.length)) {
        return null;
    }

    const full =
        normalized.length === 3
            ? normalized
                  .split('')
                  .map((char) => char + char)
                  .join('')
            : normalized;

    return {
        r: parseInt(full.slice(0, 2), 16),
        g: parseInt(full.slice(2, 4), 16),
        b: parseInt(full.slice(4, 6), 16),
    };
}

function rgbToHsl({ r, g, b }: Rgb): Hsl {
    const rn = r / 255;
    const gn = g / 255;
    const bn = b / 255;
    const max = Math.max(rn, gn, bn);
    const min = Math.min(rn, gn, bn);
    const l = (max + min) / 2;
    const d = max - min;

    if (d === 0) {
        return { h: 0, s: 0, l };
    }

    const s = l > 0.5 ? d / (2 - max - min) : d / (max + min);
    let h = 0;

    switch (max) {
        case rn:
            h = (gn - bn) / d + (gn < bn ? 6 : 0);
            break;
        case gn:
            h = (bn - rn) / d + 2;
            break;
        default:
            h = (rn - gn) / d + 4;
            break;
    }

    return { h: h * 60, s, l };
}

function toHex({ r, g, b }: Rgb): string {
    return `#${[r, g, b]
        .map((value) => Math.round(value).toString(16).padStart(2, '0'))
        .join('')}`;
}

function perceptualDistance(first: Rgb, second: Rgb): number {
    const rMean = (first.r + second.r) / 2;
    const dr = first.r - second.r;
    const dg = first.g - second.g;
    const db = first.b - second.b;

    return (
        (2 + rMean / 256) * dr * dr +
        4 * dg * dg +
        (2 + (255 - rMean) / 256) * db * db
    );
}

function colorMatchScore(target: Rgb, candidate: Rgb): number {
    const tHsl = rgbToHsl(target);
    const cHsl = rgbToHsl(candidate);
    const rgbDist = perceptualDistance(target, candidate);

    const targetIsNeutral = tHsl.s < 0.14;
    const candidateIsNeutral = cHsl.s < 0.14;

    if (targetIsNeutral !== candidateIsNeutral) {
        return rgbDist + 28000;
    }

    if (targetIsNeutral && candidateIsNeutral) {
        const lightnessDiff = Math.abs(tHsl.l - cHsl.l);

        return rgbDist + lightnessDiff * lightnessDiff * 40000;
    }

    const rawHueDiff = Math.abs(tHsl.h - cHsl.h);
    const hueDiff = Math.min(rawHueDiff, 360 - rawHueDiff);
    const lightnessDiff = Math.abs(tHsl.l - cHsl.l);

    return (
        rgbDist * 0.45 +
        hueDiff * hueDiff * 18 +
        lightnessDiff * lightnessDiff * 32000
    );
}

function rgbDistanceSq(first: Rgb, second: Rgb): number {
    const dr = first.r - second.r;
    const dg = first.g - second.g;
    const db = first.b - second.b;

    return dr * dr + dg * dg + db * db;
}

function loadImage(url: string): Promise<HTMLImageElement> {
    return new Promise((resolve, reject) => {
        const image = new window.Image();

        image.crossOrigin = 'anonymous';
        image.onload = () => resolve(image);
        image.onerror = () => reject(new Error('No se pudo leer la imagen'));
        image.src = url;
    });
}

function sampleBorderBackground(
    data: Uint8ClampedArray,
    width: number,
    height: number,
): Rgb | null {
    const buckets = new Map<
        string,
        { count: number; r: number; g: number; b: number }
    >();
    const marginX = Math.max(2, Math.floor(width * 0.08));
    const marginY = Math.max(2, Math.floor(height * 0.08));

    for (let y = 0; y < height; y++) {
        for (let x = 0; x < width; x++) {
            const isBorder =
                x < marginX ||
                x >= width - marginX ||
                y < marginY ||
                y >= height - marginY;

            if (!isBorder) {
                continue;
            }

            const index = (y * width + x) * 4;

            if (data[index + 3] < 128) {
                continue;
            }

            const r = data[index];
            const g = data[index + 1];
            const b = data[index + 2];
            const key = `${Math.round(r / 16)}-${Math.round(g / 16)}-${Math.round(b / 16)}`;
            const bucket = buckets.get(key) ?? { count: 0, r: 0, g: 0, b: 0 };

            bucket.count += 1;
            bucket.r += r;
            bucket.g += g;
            bucket.b += b;
            buckets.set(key, bucket);
        }
    }

    let dominant: { count: number; r: number; g: number; b: number } | null =
        null;

    for (const bucket of buckets.values()) {
        if (!dominant || bucket.count > dominant.count) {
            dominant = bucket;
        }
    }

    if (!dominant) {
        return null;
    }

    return {
        r: dominant.r / dominant.count,
        g: dominant.g / dominant.count,
        b: dominant.b / dominant.count,
    };
}

function isBackgroundPixel(pixel: Rgb, borderBg: Rgb | null): boolean {
    const max = Math.max(pixel.r, pixel.g, pixel.b);
    const min = Math.min(pixel.r, pixel.g, pixel.b);

    if (max > 228 && max - min < 22) {
        return true;
    }

    if (borderBg && rgbDistanceSq(pixel, borderBg) < 1800) {
        return true;
    }

    return false;
}

export async function detectDominantHexFromUrl(
    url: string,
): Promise<string | null> {
    try {
        const image = await loadImage(url);
        const size = 64;
        const canvas = document.createElement('canvas');
        const context = canvas.getContext('2d', { willReadFrequently: true });

        if (!context) {
            return null;
        }

        const ratio = Math.min(size / image.width, size / image.height, 1);

        canvas.width = Math.max(1, Math.round(image.width * ratio));
        canvas.height = Math.max(1, Math.round(image.height * ratio));
        context.drawImage(image, 0, 0, canvas.width, canvas.height);

        const { data } = context.getImageData(
            0,
            0,
            canvas.width,
            canvas.height,
        );
        const borderBg = sampleBorderBackground(
            data,
            canvas.width,
            canvas.height,
        );
        const buckets = new Map<
            string,
            { weight: number; r: number; g: number; b: number }
        >();
        const centerFallbackBuckets = new Map<
            string,
            { weight: number; r: number; g: number; b: number }
        >();

        const centerMinX = canvas.width * 0.2;
        const centerMaxX = canvas.width * 0.8;
        const centerMinY = canvas.height * 0.18;
        const centerMaxY = canvas.height * 0.82;

        for (let y = 0; y < canvas.height; y++) {
            for (let x = 0; x < canvas.width; x++) {
                const index = (y * canvas.width + x) * 4;
                const alpha = data[index + 3];

                if (alpha < 128) {
                    continue;
                }

                const pixel = {
                    r: data[index],
                    g: data[index + 1],
                    b: data[index + 2],
                };
                const inCenter =
                    x >= centerMinX &&
                    x <= centerMaxX &&
                    y >= centerMinY &&
                    y <= centerMaxY;
                const pixelWeight = inCenter ? 2 : 1;
                const key = `${Math.round(pixel.r / 16)}-${Math.round(pixel.g / 16)}-${Math.round(pixel.b / 16)}`;

                if (
                    x >= canvas.width * 0.3 &&
                    x <= canvas.width * 0.7 &&
                    y >= canvas.height * 0.25 &&
                    y <= canvas.height * 0.75
                ) {
                    const cb = centerFallbackBuckets.get(key) ?? {
                        weight: 0,
                        r: 0,
                        g: 0,
                        b: 0,
                    };

                    cb.weight += 1;
                    cb.r += pixel.r;
                    cb.g += pixel.g;
                    cb.b += pixel.b;
                    centerFallbackBuckets.set(key, cb);
                }

                if (isBackgroundPixel(pixel, borderBg)) {
                    continue;
                }

                const bucket = buckets.get(key) ?? {
                    weight: 0,
                    r: 0,
                    g: 0,
                    b: 0,
                };

                bucket.weight += pixelWeight;
                bucket.r += pixel.r * pixelWeight;
                bucket.g += pixel.g * pixelWeight;
                bucket.b += pixel.b * pixelWeight;
                buckets.set(key, bucket);
            }
        }

        const sourceBuckets =
            buckets.size > 0 ? buckets : centerFallbackBuckets;

        let best: { weight: number; r: number; g: number; b: number } | null =
            null;

        for (const bucket of sourceBuckets.values()) {
            if (!best || bucket.weight > best.weight) {
                best = bucket;
            }
        }

        if (!best || best.weight === 0) {
            return null;
        }

        return toHex({
            r: best.r / best.weight,
            g: best.g / best.weight,
            b: best.b / best.weight,
        });
    } catch {
        return null;
    }
}

export async function detectDominantHex(file: File): Promise<string | null> {
    const url = URL.createObjectURL(file);

    try {
        return await detectDominantHexFromUrl(url);
    } finally {
        URL.revokeObjectURL(url);
    }
}

export function findClosestColorId(
    hex: string,
    colors: ColorOption[],
): number | null {
    const target = hexToRgb(hex);

    if (!target) {
        return null;
    }

    let closestId: number | null = null;
    let closestScore = Number.POSITIVE_INFINITY;

    for (const color of colors) {
        if (!color.codigo_hex) {
            continue;
        }

        const candidate = hexToRgb(color.codigo_hex);

        if (!candidate) {
            continue;
        }

        const currentScore = colorMatchScore(target, candidate);

        if (currentScore < closestScore) {
            closestScore = currentScore;
            closestId = color.id;
        }
    }

    return closestId;
}

export function matchImageColorsOneToOne(
    hexes: (string | null)[],
    colors: ColorOption[],
): (number | null)[] {
    const result: (number | null)[] = Array(hexes.length).fill(null);
    const validColors = colors
        .map((color) => ({
            id: color.id,
            rgb: color.codigo_hex ? hexToRgb(color.codigo_hex) : null,
        }))
        .filter((item): item is { id: number; rgb: Rgb } => item.rgb !== null);

    if (validColors.length === 0) {
        return result;
    }

    const pairs: { imgIdx: number; colorId: number; score: number }[] = [];

    hexes.forEach((hex, imgIdx) => {
        if (!hex) {
            return;
        }

        const target = hexToRgb(hex);

        if (!target) {
            return;
        }

        for (const candidate of validColors) {
            pairs.push({
                imgIdx,
                colorId: candidate.id,
                score: colorMatchScore(target, candidate.rgb),
            });
        }
    });

    pairs.sort((a, b) => a.score - b.score);

    const usedImages = new Set<number>();
    const usedColors = new Set<number>();

    for (const pair of pairs) {
        if (usedImages.has(pair.imgIdx) || usedColors.has(pair.colorId)) {
            continue;
        }

        result[pair.imgIdx] = pair.colorId;
        usedImages.add(pair.imgIdx);
        usedColors.add(pair.colorId);
    }

    hexes.forEach((hex, imgIdx) => {
        if (result[imgIdx] === null && hex) {
            result[imgIdx] = findClosestColorId(hex, colors);
        }
    });

    return result;
}

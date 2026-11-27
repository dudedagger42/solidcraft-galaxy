const TAU: f32 = 6.2831853;
const PI: f32 = 3.1415927;

fn background(px: ScPixel) -> vec4<f32> {
    let ray = px.ray;
    let uv = vec2<f32>(atan2(ray.y, ray.x) / TAU + 0.5, 0.5 - asin(clamp(ray.z, -1.0, 1.0)) / PI);
    // The level by hand: where u wraps the GPU's own choice is a tiny level and draws a seam.
    let width = f32(textureDimensions(galaxy, 0).x);
    let per_pixel = width / TAU * (2.0 * length(sc.up.xyz) / max(sc.size.y, 1.0));
    let level = log2(max(per_pixel, 1.0));
    return vec4<f32>(textureSampleLevel(galaxy, sc_repeat, uv, level).rgb, 1.0);
}

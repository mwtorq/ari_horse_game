import SpriteKit

/// Metal-backed SpriteKit shaders (Horse Tales soft light + atmospheric grade).
enum MetalShaderLibrary {
    /// Soft key-light grade: Horse Tales warm sun, cool fill, soft rim — no harsh contrast.
    static func softPainterlyLight() -> SKShader {
        SKShader(source: """
        void main() {
            vec4 tex = texture2D(u_texture, v_tex_coord);
            if (tex.a < 0.01) { gl_FragColor = vec4(0.0); return; }

            // Soft diagonal key (sun from upper-left) + cool fill from lower-right
            float keyAmt = smoothstep(0.0, 1.0, v_tex_coord.y * 0.52 + (1.0 - v_tex_coord.x) * 0.48);
            float key = mix(0.83, 1.18, keyAmt);
            float fill = mix(1.06, 0.89, keyAmt);
            float rim = smoothstep(0.36, 1.0, v_tex_coord.x) * (0.12 + 0.09 * (1.0 - v_tex_coord.y));
            vec3 warm = vec3(1.10, 1.04, 0.90);  // cream-ochre sun
            vec3 cool = vec3(0.84, 0.93, 1.08);  // sky fill
            float shade = 1.0 - smoothstep(0.08, 0.82, 1.0 - v_tex_coord.y);
            vec3 lit = mix(tex.rgb * cool * fill, tex.rgb * warm * key, shade);
            lit += vec3(rim * 1.05, rim * 0.94, rim * 0.64);
            // Soft contact shade under silhouette
            float under = smoothstep(0.48, 0.96, v_tex_coord.y);
            lit *= mix(1.0, 0.86, under);
            // Soft top-left specular kiss (Horse Tales sun catch)
            float kiss = smoothstep(0.52, 1.0, (1.0 - v_tex_coord.x) * 0.55 + (1.0 - v_tex_coord.y) * 0.45);
            lit += vec3(0.045, 0.038, 0.022) * kiss;
            // Gentle ranch saturation (never neon)
            float luma = dot(lit, vec3(0.299, 0.587, 0.114));
            lit = mix(vec3(luma), lit, 1.16);
            gl_FragColor = vec4(clamp(lit, 0.0, 1.0), tex.a);
        }
        """)
    }

    /// Meadow / ground: soft multi-octave micro-variation (never flat or pixel-speckle).
    static func meadowGrain() -> SKShader {
        SKShader(source: """
        void main() {
            vec4 tex = texture2D(u_texture, v_tex_coord);
            vec2 uv = v_tex_coord;
            float n1 = fract(sin(dot(uv * 180.0, vec2(12.9898, 78.233))) * 43758.5453);
            float n2 = fract(sin(dot(uv * 64.0, vec2(39.346, 11.135))) * 24634.6345);
            float n3 = fract(sin(dot(uv * 12.0, vec2(7.913, 53.271))) * 15271.3912);
            float grain = (n1 - 0.5) * 0.028 + (n2 - 0.5) * 0.036 + (n3 - 0.5) * 0.022;
            // Soft sun-direction grade (upper-left warmer)
            float sun = smoothstep(0.0, 1.0, uv.x * 0.35 + (1.0 - uv.y) * 0.65);
            vec3 warm = vec3(1.06, 1.025, 0.91);
            vec3 cool = vec3(0.87, 0.94, 0.90);
            vec3 c = tex.rgb * mix(cool, warm, sun);
            c += vec3(grain * 0.52, grain, grain * 0.44);
            // Soft ochre lift in mid tones (Horse Tales ranch floor)
            float midLuma = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
            float mid = smoothstep(0.25, 0.75, midLuma);
            c = mix(c, c * vec3(1.05, 1.00, 0.89), mid * 0.14);
            // Soft vignette toward cool shadow at lower edge
            float v = smoothstep(0.0, 0.40, uv.y);
            c = mix(c * vec3(0.83, 0.87, 0.85), c, v);
            gl_FragColor = vec4(clamp(c, 0.0, 1.0), tex.a);
        }
        """)
    }

    /// Distant haze: desaturate + lift toward cream-sky (Horse Tales atmosphere).
    static func atmosphericHaze() -> SKShader {
        SKShader(source: """
        void main() {
            vec4 tex = texture2D(u_texture, v_tex_coord);
            float luma = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
            vec3 hazeCool = vec3(0.70, 0.82, 0.92);
            vec3 hazeWarm = vec3(0.90, 0.86, 0.72);
            vec3 haze = mix(hazeWarm, hazeCool, v_tex_coord.y);
            float amount = 0.36 + 0.32 * v_tex_coord.y;
            vec3 c = mix(tex.rgb, mix(vec3(luma), haze, 0.64), amount);
            // Soft lift toward cream horizon
            c = mix(c, hazeWarm, 0.10 * (1.0 - v_tex_coord.y));
            // Soft cool sky wash at top of haze band
            c = mix(c, hazeCool, 0.06 * v_tex_coord.y);
            gl_FragColor = vec4(c, tex.a * 0.86);
        }
        """)
    }

    /// Feather silhouette edges slightly (reduces cut-out look on upscaled sprites).
    static func softEdgeFeather() -> SKShader {
        SKShader(source: """
        void main() {
            vec4 c = texture2D(u_texture, v_tex_coord);
            float a = c.a;
            // Soften near-transparent fringe
            a = smoothstep(0.05, 0.55, a);
            gl_FragColor = vec4(c.rgb, a * c.a);
        }
        """)
    }
}

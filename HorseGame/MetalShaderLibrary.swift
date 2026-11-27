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
            float keyAmt = smoothstep(0.0, 1.0, v_tex_coord.y * 0.50 + (1.0 - v_tex_coord.x) * 0.50);
            float key = mix(0.81, 1.22, keyAmt);
            float fill = mix(1.08, 0.87, keyAmt);
            float rim = smoothstep(0.32, 1.0, v_tex_coord.x) * (0.14 + 0.10 * (1.0 - v_tex_coord.y));
            vec3 warm = vec3(1.12, 1.05, 0.88);  // cream-ochre sun
            vec3 cool = vec3(0.82, 0.92, 1.10);  // sky fill
            float shade = 1.0 - smoothstep(0.06, 0.84, 1.0 - v_tex_coord.y);
            vec3 lit = mix(tex.rgb * cool * fill, tex.rgb * warm * key, shade);
            lit += vec3(rim * 1.10, rim * 0.96, rim * 0.62);
            // Soft contact shade under silhouette
            float under = smoothstep(0.46, 0.97, v_tex_coord.y);
            lit *= mix(1.0, 0.84, under);
            // Soft top-left specular kiss (Horse Tales sun catch)
            float kiss = smoothstep(0.48, 1.0, (1.0 - v_tex_coord.x) * 0.55 + (1.0 - v_tex_coord.y) * 0.45);
            lit += vec3(0.055, 0.044, 0.024) * kiss;
            // Soft secondary cheek/shoulder catch
            float kiss2 = smoothstep(0.60, 1.0, (1.0 - v_tex_coord.x) * 0.40 + (1.0 - v_tex_coord.y) * 0.60);
            lit += vec3(0.025, 0.020, 0.012) * kiss2;
            // Gentle ranch saturation (never neon)
            float luma = dot(lit, vec3(0.299, 0.587, 0.114));
            lit = mix(vec3(luma), lit, 1.18);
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
            float grain = (n1 - 0.5) * 0.032 + (n2 - 0.5) * 0.040 + (n3 - 0.5) * 0.026;
            // Soft sun-direction grade (upper-left warmer)
            float sun = smoothstep(0.0, 1.0, uv.x * 0.32 + (1.0 - uv.y) * 0.68);
            vec3 warm = vec3(1.09, 1.04, 0.89);
            vec3 cool = vec3(0.85, 0.94, 0.90);
            vec3 c = tex.rgb * mix(cool, warm, sun);
            c += vec3(grain * 0.54, grain, grain * 0.42);
            // Soft ochre lift in mid tones (Horse Tales ranch floor)
            float midLuma = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
            float mid = smoothstep(0.22, 0.78, midLuma);
            c = mix(c, c * vec3(1.08, 1.02, 0.87), mid * 0.18);
            // Soft clover fleck lift (bright micros)
            float fleck = smoothstep(0.80, 1.0, n1) * 0.045;
            c += vec3(fleck * 0.9, fleck * 0.85, fleck * 0.45);
            // Soft blade streak hint along vertical grain
            float blade = smoothstep(0.88, 1.0, n2) * 0.025;
            c += vec3(blade * 0.55, blade * 0.70, blade * 0.30);
            // Soft vignette toward cool shadow at lower edge
            float v = smoothstep(0.0, 0.42, uv.y);
            c = mix(c * vec3(0.80, 0.85, 0.84), c, v);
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
            vec3 hazeCool = vec3(0.68, 0.80, 0.94);
            vec3 hazeWarm = vec3(0.92, 0.86, 0.70);
            vec3 haze = mix(hazeWarm, hazeCool, v_tex_coord.y);
            float amount = 0.38 + 0.34 * v_tex_coord.y;
            vec3 c = mix(tex.rgb, mix(vec3(luma), haze, 0.66), amount);
            // Soft lift toward cream horizon
            c = mix(c, hazeWarm, 0.12 * (1.0 - v_tex_coord.y));
            // Soft cool sky wash at top of haze band
            c = mix(c, hazeCool, 0.08 * v_tex_coord.y);
            gl_FragColor = vec4(c, tex.a * 0.84);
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

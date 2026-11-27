import SpriteKit

/// Metal-backed SpriteKit shaders (Horse Tales soft light + atmospheric grade).
enum MetalShaderLibrary {
    /// Soft key-light grade: lifts midtones, cools shadows, warm rim — no harsh contrast.
    static func softPainterlyLight() -> SKShader {
        SKShader(source: """
        void main() {
            vec4 tex = texture2D(u_texture, v_tex_coord);
            if (tex.a < 0.01) { gl_FragColor = vec4(0.0); return; }

            // Soft vertical key (sun from upper-left feel)
            float key = mix(0.82, 1.08, smoothstep(0.0, 1.0, v_tex_coord.y));
            float rim = smoothstep(0.55, 1.0, v_tex_coord.x) * 0.08;
            vec3 warm = vec3(1.04, 1.01, 0.96);
            vec3 cool = vec3(0.92, 0.96, 1.02);
            float shade = 1.0 - smoothstep(0.15, 0.75, 1.0 - v_tex_coord.y);
            vec3 lit = mix(tex.rgb * cool, tex.rgb * warm, shade);
            lit = lit * key + vec3(rim);
            // Gentle saturation toward meadow greens (ranch neutrals)
            float luma = dot(lit, vec3(0.299, 0.587, 0.114));
            lit = mix(vec3(luma), lit, 1.08);
            gl_FragColor = vec4(clamp(lit, 0.0, 1.0), tex.a);
        }
        """)
    }

    /// Meadow / ground: soft micro-variation so large planes never read as flat pixels.
    static func meadowGrain() -> SKShader {
        SKShader(source: """
        void main() {
            vec4 tex = texture2D(u_texture, v_tex_coord);
            float n = fract(sin(dot(v_tex_coord * 240.0, vec2(12.9898, 78.233))) * 43758.5453);
            float grain = (n - 0.5) * 0.035;
            vec3 c = tex.rgb + vec3(grain * 0.6, grain, grain * 0.4);
            // Soft vignette toward cool shadow in lower edge
            float v = smoothstep(0.0, 0.35, v_tex_coord.y);
            c = mix(c * vec3(0.88, 0.92, 0.90), c, v);
            gl_FragColor = vec4(c, tex.a);
        }
        """)
    }

    /// Distant haze: desaturate + lift toward sky blue for atmospheric depth.
    static func atmosphericHaze() -> SKShader {
        SKShader(source: """
        void main() {
            vec4 tex = texture2D(u_texture, v_tex_coord);
            float luma = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
            vec3 haze = vec3(0.72, 0.82, 0.92);
            float amount = 0.35 + 0.25 * v_tex_coord.y;
            vec3 c = mix(tex.rgb, mix(vec3(luma), haze, 0.55), amount);
            gl_FragColor = vec4(c, tex.a * 0.92);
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

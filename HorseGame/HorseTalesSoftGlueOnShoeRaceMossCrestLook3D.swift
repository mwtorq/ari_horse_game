import SceneKit
import UIKit

/// Soft HT SoftGlueOnShoeRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlueOnShoeRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLGBlooms(on: root)
        addGLGStems(on: root)
        addGLGLeaves(on: root)
        addGLGBees(on: root)
        addGLGDew(on: root)
        addGLGGrass(on: root)
        addGLGButterfly(on: root)
        addGLGStone(on: root)
        addGLGSoil(on: root)
        addGLGCloth(on: root)
        addGLGBase(on: root)
        addGLGShadow(on: root)
        polishSoftGlueOnShoeRaceMossCrestMaterials(on: root)
    }

    private static func addGLGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlueOnShoeRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLGStems(on root: SCNNode) {
        if root.childNode(withName: "htGLGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlueOnShoeRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlueOnShoeRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLGBees(on root: SCNNode) {
        if root.childNode(withName: "htGLGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlueOnShoeRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLGDew(on root: SCNNode) {
        if root.childNode(withName: "htGLGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlueOnShoeRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlueOnShoeRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlueOnShoeRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLGStone(on root: SCNNode) {
        if root.childNode(withName: "htGLGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlueOnShoeRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlueOnShoeRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlueOnShoeRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLGBase(on root: SCNNode) {
        if root.childNode(withName: "htGLGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlueOnShoeRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGlueOnShoeRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlueOnShoeRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

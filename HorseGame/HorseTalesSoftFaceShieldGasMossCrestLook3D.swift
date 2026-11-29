import SceneKit
import UIKit

/// Soft HT SoftFaceShieldGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceShieldGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXHBlooms(on: root)
        addEXHStems(on: root)
        addEXHLeaves(on: root)
        addEXHBees(on: root)
        addEXHDew(on: root)
        addEXHGrass(on: root)
        addEXHButterfly(on: root)
        addEXHStone(on: root)
        addEXHSoil(on: root)
        addEXHCloth(on: root)
        addEXHBase(on: root)
        addEXHShadow(on: root)
        polishSoftFaceShieldGasMossCrestMaterials(on: root)
    }

    private static func addEXHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceShieldGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXHStems(on root: SCNNode) {
        if root.childNode(withName: "htEXHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceShieldGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceShieldGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXHBees(on root: SCNNode) {
        if root.childNode(withName: "htEXHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceShieldGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXHDew(on root: SCNNode) {
        if root.childNode(withName: "htEXHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceShieldGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXHGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceShieldGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceShieldGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXHStone(on root: SCNNode) {
        if root.childNode(withName: "htEXHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceShieldGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXHSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFaceShieldGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXHCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFaceShieldGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXHBase(on root: SCNNode) {
        if root.childNode(withName: "htEXHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFaceShieldGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXHShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFaceShieldGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceShieldGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

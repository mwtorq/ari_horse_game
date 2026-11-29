import SceneKit
import UIKit

/// Soft HT SoftLeatherGlovesGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherGlovesGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXIBlooms(on: root)
        addEXIStems(on: root)
        addEXILeaves(on: root)
        addEXIBees(on: root)
        addEXIDew(on: root)
        addEXIGrass(on: root)
        addEXIButterfly(on: root)
        addEXIStone(on: root)
        addEXISoil(on: root)
        addEXICloth(on: root)
        addEXIBase(on: root)
        addEXIShadow(on: root)
        polishSoftLeatherGlovesGasMossCrestMaterials(on: root)
    }

    private static func addEXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherGlovesGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXIStems(on root: SCNNode) {
        if root.childNode(withName: "htEXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherGlovesGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherGlovesGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXIBees(on root: SCNNode) {
        if root.childNode(withName: "htEXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherGlovesGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXIDew(on root: SCNNode) {
        if root.childNode(withName: "htEXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherGlovesGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherGlovesGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherGlovesGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXIStone(on root: SCNNode) {
        if root.childNode(withName: "htEXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherGlovesGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXISoil(on root: SCNNode) {
        if root.childNode(withName: "htEXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherGlovesGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXICloth(on root: SCNNode) {
        if root.childNode(withName: "htEXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherGlovesGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXIBase(on root: SCNNode) {
        if root.childNode(withName: "htEXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherGlovesGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLeatherGlovesGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherGlovesGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

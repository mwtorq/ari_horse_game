import SceneKit
import UIKit

/// Soft HT SoftChainGasMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainGasMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXPBlooms(on: root)
        addEXPStems(on: root)
        addEXPLeaves(on: root)
        addEXPBees(on: root)
        addEXPDew(on: root)
        addEXPGrass(on: root)
        addEXPButterfly(on: root)
        addEXPStone(on: root)
        addEXPSoil(on: root)
        addEXPCloth(on: root)
        addEXPBase(on: root)
        addEXPShadow(on: root)
        polishSoftChainGasMossCrestMaterials(on: root)
    }

    private static func addEXPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainGasMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXPStems(on root: SCNNode) {
        if root.childNode(withName: "htEXPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainGasMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainGasMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXPBees(on root: SCNNode) {
        if root.childNode(withName: "htEXPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainGasMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXPDew(on root: SCNNode) {
        if root.childNode(withName: "htEXPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainGasMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainGasMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainGasMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXPStone(on root: SCNNode) {
        if root.childNode(withName: "htEXPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainGasMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChainGasMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChainGasMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXPBase(on root: SCNNode) {
        if root.childNode(withName: "htEXPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChainGasMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChainGasMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainGasMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

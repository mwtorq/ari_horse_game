import SceneKit
import UIKit

/// Soft HT SoftBitSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZPBlooms(on: root)
        addHZPStems(on: root)
        addHZPLeaves(on: root)
        addHZPBees(on: root)
        addHZPDew(on: root)
        addHZPGrass(on: root)
        addHZPButterfly(on: root)
        addHZPStone(on: root)
        addHZPSoil(on: root)
        addHZPCloth(on: root)
        addHZPBase(on: root)
        addHZPShadow(on: root)
        polishSoftBitSpongeMossCrestMaterials(on: root)
    }

    private static func addHZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZPStems(on root: SCNNode) {
        if root.childNode(withName: "htHZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZPBees(on root: SCNNode) {
        if root.childNode(withName: "htHZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZPDew(on root: SCNNode) {
        if root.childNode(withName: "htHZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZPStone(on root: SCNNode) {
        if root.childNode(withName: "htHZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZPBase(on root: SCNNode) {
        if root.childNode(withName: "htHZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

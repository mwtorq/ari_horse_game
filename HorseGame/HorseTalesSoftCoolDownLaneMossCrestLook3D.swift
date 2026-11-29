import SceneKit
import UIKit

/// Soft HT SoftCoolDownLaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolDownLaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZPBlooms(on: root)
        addAZPStems(on: root)
        addAZPLeaves(on: root)
        addAZPBees(on: root)
        addAZPDew(on: root)
        addAZPGrass(on: root)
        addAZPButterfly(on: root)
        addAZPStone(on: root)
        addAZPSoil(on: root)
        addAZPCloth(on: root)
        addAZPBase(on: root)
        addAZPShadow(on: root)
        polishSoftCoolDownLaneMossCrestMaterials(on: root)
    }

    private static func addAZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolDownLaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZPStems(on root: SCNNode) {
        if root.childNode(withName: "htAZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolDownLaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolDownLaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZPBees(on root: SCNNode) {
        if root.childNode(withName: "htAZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolDownLaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZPDew(on root: SCNNode) {
        if root.childNode(withName: "htAZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolDownLaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolDownLaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolDownLaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZPStone(on root: SCNNode) {
        if root.childNode(withName: "htAZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolDownLaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoolDownLaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoolDownLaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZPBase(on root: SCNNode) {
        if root.childNode(withName: "htAZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoolDownLaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZPShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoolDownLaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolDownLaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

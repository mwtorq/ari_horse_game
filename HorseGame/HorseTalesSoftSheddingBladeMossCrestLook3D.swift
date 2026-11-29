import SceneKit
import UIKit

/// Soft HT SoftSheddingBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSheddingBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVPBlooms(on: root)
        addAVPStems(on: root)
        addAVPLeaves(on: root)
        addAVPBees(on: root)
        addAVPDew(on: root)
        addAVPGrass(on: root)
        addAVPButterfly(on: root)
        addAVPStone(on: root)
        addAVPSoil(on: root)
        addAVPCloth(on: root)
        addAVPBase(on: root)
        addAVPShadow(on: root)
        polishSoftSheddingBladeMossCrestMaterials(on: root)
    }

    private static func addAVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSheddingBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVPStems(on root: SCNNode) {
        if root.childNode(withName: "htAVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSheddingBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSheddingBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVPBees(on root: SCNNode) {
        if root.childNode(withName: "htAVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSheddingBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVPDew(on root: SCNNode) {
        if root.childNode(withName: "htAVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSheddingBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSheddingBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSheddingBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVPStone(on root: SCNNode) {
        if root.childNode(withName: "htAVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSheddingBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSheddingBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSheddingBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVPBase(on root: SCNNode) {
        if root.childNode(withName: "htAVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSheddingBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSheddingBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSheddingBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

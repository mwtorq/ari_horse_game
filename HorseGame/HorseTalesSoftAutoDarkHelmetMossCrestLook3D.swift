import SceneKit
import UIKit

/// Soft HT SoftAutoDarkHelmetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutoDarkHelmetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHPBlooms(on: root)
        addEHPStems(on: root)
        addEHPLeaves(on: root)
        addEHPBees(on: root)
        addEHPDew(on: root)
        addEHPGrass(on: root)
        addEHPButterfly(on: root)
        addEHPStone(on: root)
        addEHPSoil(on: root)
        addEHPCloth(on: root)
        addEHPBase(on: root)
        addEHPShadow(on: root)
        polishSoftAutoDarkHelmetMossCrestMaterials(on: root)
    }

    private static func addEHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutoDarkHelmetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHPStems(on root: SCNNode) {
        if root.childNode(withName: "htEHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutoDarkHelmetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutoDarkHelmetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHPBees(on root: SCNNode) {
        if root.childNode(withName: "htEHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutoDarkHelmetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHPDew(on root: SCNNode) {
        if root.childNode(withName: "htEHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutoDarkHelmetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutoDarkHelmetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutoDarkHelmetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHPStone(on root: SCNNode) {
        if root.childNode(withName: "htEHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutoDarkHelmetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoDarkHelmetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoDarkHelmetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHPBase(on root: SCNNode) {
        if root.childNode(withName: "htEHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoDarkHelmetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAutoDarkHelmetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutoDarkHelmetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

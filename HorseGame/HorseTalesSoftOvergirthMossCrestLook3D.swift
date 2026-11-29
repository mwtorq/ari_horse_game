import SceneKit
import UIKit

/// Soft HT SoftOvergirthMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOvergirthMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVZBlooms(on: root)
        addAVZStems(on: root)
        addAVZLeaves(on: root)
        addAVZBees(on: root)
        addAVZDew(on: root)
        addAVZGrass(on: root)
        addAVZButterfly(on: root)
        addAVZStone(on: root)
        addAVZSoil(on: root)
        addAVZCloth(on: root)
        addAVZBase(on: root)
        addAVZShadow(on: root)
        polishSoftOvergirthMossCrestMaterials(on: root)
    }

    private static func addAVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOvergirthMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVZStems(on root: SCNNode) {
        if root.childNode(withName: "htAVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOvergirthMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOvergirthMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVZBees(on root: SCNNode) {
        if root.childNode(withName: "htAVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOvergirthMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVZDew(on root: SCNNode) {
        if root.childNode(withName: "htAVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOvergirthMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOvergirthMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOvergirthMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVZStone(on root: SCNNode) {
        if root.childNode(withName: "htAVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOvergirthMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOvergirthMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOvergirthMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVZBase(on root: SCNNode) {
        if root.childNode(withName: "htAVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOvergirthMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOvergirthMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOvergirthMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

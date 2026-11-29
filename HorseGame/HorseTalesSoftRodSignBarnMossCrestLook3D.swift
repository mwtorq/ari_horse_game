import SceneKit
import UIKit

/// Soft HT SoftRodSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIZBlooms(on: root)
        addKIZStems(on: root)
        addKIZLeaves(on: root)
        addKIZBees(on: root)
        addKIZDew(on: root)
        addKIZGrass(on: root)
        addKIZButterfly(on: root)
        addKIZStone(on: root)
        addKIZSoil(on: root)
        addKIZCloth(on: root)
        addKIZBase(on: root)
        addKIZShadow(on: root)
        polishSoftRodSignBarnMossCrestMaterials(on: root)
    }

    private static func addKIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIZStems(on root: SCNNode) {
        if root.childNode(withName: "htKIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIZBees(on root: SCNNode) {
        if root.childNode(withName: "htKIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIZDew(on root: SCNNode) {
        if root.childNode(withName: "htKIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIZStone(on root: SCNNode) {
        if root.childNode(withName: "htKIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIZBase(on root: SCNNode) {
        if root.childNode(withName: "htKIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRodSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

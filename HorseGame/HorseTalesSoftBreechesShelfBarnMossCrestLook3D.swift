import SceneKit
import UIKit

/// Soft HT SoftBreechesShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIICBlooms(on: root)
        addIICStems(on: root)
        addIICLeaves(on: root)
        addIICBees(on: root)
        addIICDew(on: root)
        addIICGrass(on: root)
        addIICButterfly(on: root)
        addIICStone(on: root)
        addIICSoil(on: root)
        addIICCloth(on: root)
        addIICBase(on: root)
        addIICShadow(on: root)
        polishSoftBreechesShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIICStems(on root: SCNNode) {
        if root.childNode(withName: "htIICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIICBees(on root: SCNNode) {
        if root.childNode(withName: "htIICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIICDew(on root: SCNNode) {
        if root.childNode(withName: "htIICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIICGrass(on root: SCNNode) {
        if root.childNode(withName: "htIICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIICStone(on root: SCNNode) {
        if root.childNode(withName: "htIICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIICSoil(on root: SCNNode) {
        if root.childNode(withName: "htIICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIICCloth(on root: SCNNode) {
        if root.childNode(withName: "htIICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIICBase(on root: SCNNode) {
        if root.childNode(withName: "htIICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIICShadow(on root: SCNNode) {
        if root.childNode(withName: "htIICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIICShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

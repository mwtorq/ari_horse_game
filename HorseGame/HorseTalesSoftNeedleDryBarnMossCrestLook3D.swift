import SceneKit
import UIKit

/// Soft HT SoftNeedleDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCZBlooms(on: root)
        addKCZStems(on: root)
        addKCZLeaves(on: root)
        addKCZBees(on: root)
        addKCZDew(on: root)
        addKCZGrass(on: root)
        addKCZButterfly(on: root)
        addKCZStone(on: root)
        addKCZSoil(on: root)
        addKCZCloth(on: root)
        addKCZBase(on: root)
        addKCZShadow(on: root)
        polishSoftNeedleDryBarnMossCrestMaterials(on: root)
    }

    private static func addKCZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCZStems(on root: SCNNode) {
        if root.childNode(withName: "htKCZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCZBees(on root: SCNNode) {
        if root.childNode(withName: "htKCZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCZDew(on root: SCNNode) {
        if root.childNode(withName: "htKCZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCZStone(on root: SCNNode) {
        if root.childNode(withName: "htKCZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCZBase(on root: SCNNode) {
        if root.childNode(withName: "htKCZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

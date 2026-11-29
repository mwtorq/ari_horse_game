import SceneKit
import UIKit

/// Soft HT SoftCrestStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVZBlooms(on: root)
        addJVZStems(on: root)
        addJVZLeaves(on: root)
        addJVZBees(on: root)
        addJVZDew(on: root)
        addJVZGrass(on: root)
        addJVZButterfly(on: root)
        addJVZStone(on: root)
        addJVZSoil(on: root)
        addJVZCloth(on: root)
        addJVZBase(on: root)
        addJVZShadow(on: root)
        polishSoftCrestStandBarnMossCrestMaterials(on: root)
    }

    private static func addJVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVZStems(on root: SCNNode) {
        if root.childNode(withName: "htJVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVZBees(on root: SCNNode) {
        if root.childNode(withName: "htJVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVZDew(on root: SCNNode) {
        if root.childNode(withName: "htJVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVZStone(on root: SCNNode) {
        if root.childNode(withName: "htJVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVZBase(on root: SCNNode) {
        if root.childNode(withName: "htJVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

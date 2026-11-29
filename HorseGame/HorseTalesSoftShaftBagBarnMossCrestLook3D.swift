import SceneKit
import UIKit

/// Soft HT SoftShaftBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGDBlooms(on: root)
        addKGDStems(on: root)
        addKGDLeaves(on: root)
        addKGDBees(on: root)
        addKGDDew(on: root)
        addKGDGrass(on: root)
        addKGDButterfly(on: root)
        addKGDStone(on: root)
        addKGDSoil(on: root)
        addKGDCloth(on: root)
        addKGDBase(on: root)
        addKGDShadow(on: root)
        polishSoftShaftBagBarnMossCrestMaterials(on: root)
    }

    private static func addKGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGDStems(on root: SCNNode) {
        if root.childNode(withName: "htKGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGDBees(on root: SCNNode) {
        if root.childNode(withName: "htKGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGDDew(on root: SCNNode) {
        if root.childNode(withName: "htKGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGDStone(on root: SCNNode) {
        if root.childNode(withName: "htKGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGDBase(on root: SCNNode) {
        if root.childNode(withName: "htKGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShaftBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

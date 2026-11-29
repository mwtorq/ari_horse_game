import SceneKit
import UIKit

/// Soft HT SoftSyringeShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSyringeShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBDBlooms(on: root)
        addGBDStems(on: root)
        addGBDLeaves(on: root)
        addGBDBees(on: root)
        addGBDDew(on: root)
        addGBDGrass(on: root)
        addGBDButterfly(on: root)
        addGBDStone(on: root)
        addGBDSoil(on: root)
        addGBDCloth(on: root)
        addGBDBase(on: root)
        addGBDShadow(on: root)
        polishSoftSyringeShowBarnMossCrestMaterials(on: root)
    }

    private static func addGBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSyringeShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBDStems(on root: SCNNode) {
        if root.childNode(withName: "htGBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSyringeShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSyringeShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBDBees(on root: SCNNode) {
        if root.childNode(withName: "htGBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSyringeShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBDDew(on root: SCNNode) {
        if root.childNode(withName: "htGBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSyringeShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSyringeShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSyringeShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBDStone(on root: SCNNode) {
        if root.childNode(withName: "htGBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSyringeShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSyringeShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSyringeShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBDBase(on root: SCNNode) {
        if root.childNode(withName: "htGBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSyringeShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSyringeShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSyringeShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

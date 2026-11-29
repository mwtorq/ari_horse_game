import SceneKit
import UIKit

/// Soft HT SoftSwallowCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwallowCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHDBlooms(on: root)
        addBHDStems(on: root)
        addBHDLeaves(on: root)
        addBHDBees(on: root)
        addBHDDew(on: root)
        addBHDGrass(on: root)
        addBHDButterfly(on: root)
        addBHDStone(on: root)
        addBHDSoil(on: root)
        addBHDCloth(on: root)
        addBHDBase(on: root)
        addBHDShadow(on: root)
        polishSoftSwallowCupMossCrestMaterials(on: root)
    }

    private static func addBHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwallowCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHDStems(on root: SCNNode) {
        if root.childNode(withName: "htBHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwallowCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwallowCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHDBees(on root: SCNNode) {
        if root.childNode(withName: "htBHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwallowCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHDDew(on root: SCNNode) {
        if root.childNode(withName: "htBHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwallowCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwallowCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwallowCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHDStone(on root: SCNNode) {
        if root.childNode(withName: "htBHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwallowCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHDBase(on root: SCNNode) {
        if root.childNode(withName: "htBHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwallowCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwallowCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

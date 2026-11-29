import SceneKit
import UIKit

/// Soft HT SoftScorzoneraRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScorzoneraRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJDBlooms(on: root)
        addAJDStems(on: root)
        addAJDLeaves(on: root)
        addAJDBees(on: root)
        addAJDDew(on: root)
        addAJDGrass(on: root)
        addAJDButterfly(on: root)
        addAJDStone(on: root)
        addAJDSoil(on: root)
        addAJDCloth(on: root)
        addAJDBase(on: root)
        addAJDShadow(on: root)
        polishSoftScorzoneraRowMossCrestMaterials(on: root)
    }

    private static func addAJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softScorzoneraRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJDStems(on root: SCNNode) {
        if root.childNode(withName: "htAJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softScorzoneraRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softScorzoneraRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJDBees(on root: SCNNode) {
        if root.childNode(withName: "htAJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softScorzoneraRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJDDew(on root: SCNNode) {
        if root.childNode(withName: "htAJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softScorzoneraRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softScorzoneraRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softScorzoneraRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJDStone(on root: SCNNode) {
        if root.childNode(withName: "htAJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softScorzoneraRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScorzoneraRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScorzoneraRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJDBase(on root: SCNNode) {
        if root.childNode(withName: "htAJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScorzoneraRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScorzoneraRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScorzoneraRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftArborioRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArborioRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFDBlooms(on: root)
        addAFDStems(on: root)
        addAFDLeaves(on: root)
        addAFDBees(on: root)
        addAFDDew(on: root)
        addAFDGrass(on: root)
        addAFDButterfly(on: root)
        addAFDStone(on: root)
        addAFDSoil(on: root)
        addAFDCloth(on: root)
        addAFDBase(on: root)
        addAFDShadow(on: root)
        polishSoftArborioRowMossCrestMaterials(on: root)
    }

    private static func addAFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softArborioRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFDStems(on root: SCNNode) {
        if root.childNode(withName: "htAFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softArborioRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softArborioRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFDBees(on root: SCNNode) {
        if root.childNode(withName: "htAFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softArborioRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFDDew(on root: SCNNode) {
        if root.childNode(withName: "htAFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softArborioRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softArborioRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softArborioRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFDStone(on root: SCNNode) {
        if root.childNode(withName: "htAFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softArborioRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArborioRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArborioRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFDBase(on root: SCNNode) {
        if root.childNode(withName: "htAFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArborioRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArborioRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArborioRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

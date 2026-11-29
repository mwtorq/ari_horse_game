import SceneKit
import UIKit

/// Soft HT SoftPecanRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPecanRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALDBlooms(on: root)
        addALDStems(on: root)
        addALDLeaves(on: root)
        addALDBees(on: root)
        addALDDew(on: root)
        addALDGrass(on: root)
        addALDButterfly(on: root)
        addALDStone(on: root)
        addALDSoil(on: root)
        addALDCloth(on: root)
        addALDBase(on: root)
        addALDShadow(on: root)
        polishSoftPecanRowMossCrestMaterials(on: root)
    }

    private static func addALDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPecanRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALDStems(on root: SCNNode) {
        if root.childNode(withName: "htALDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPecanRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPecanRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALDBees(on root: SCNNode) {
        if root.childNode(withName: "htALDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPecanRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALDDew(on root: SCNNode) {
        if root.childNode(withName: "htALDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPecanRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALDGrass(on root: SCNNode) {
        if root.childNode(withName: "htALDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPecanRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPecanRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALDStone(on root: SCNNode) {
        if root.childNode(withName: "htALDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPecanRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALDSoil(on root: SCNNode) {
        if root.childNode(withName: "htALDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPecanRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALDCloth(on root: SCNNode) {
        if root.childNode(withName: "htALDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPecanRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALDBase(on root: SCNNode) {
        if root.childNode(withName: "htALDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPecanRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALDShadow(on root: SCNNode) {
        if root.childNode(withName: "htALDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPecanRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPecanRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

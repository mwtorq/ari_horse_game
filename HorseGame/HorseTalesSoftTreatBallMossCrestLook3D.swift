import SceneKit
import UIKit

/// Soft HT SoftTreatBallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreatBallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVDBlooms(on: root)
        addAVDStems(on: root)
        addAVDLeaves(on: root)
        addAVDBees(on: root)
        addAVDDew(on: root)
        addAVDGrass(on: root)
        addAVDButterfly(on: root)
        addAVDStone(on: root)
        addAVDSoil(on: root)
        addAVDCloth(on: root)
        addAVDBase(on: root)
        addAVDShadow(on: root)
        polishSoftTreatBallMossCrestMaterials(on: root)
    }

    private static func addAVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreatBallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVDStems(on root: SCNNode) {
        if root.childNode(withName: "htAVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreatBallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreatBallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVDBees(on root: SCNNode) {
        if root.childNode(withName: "htAVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreatBallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVDDew(on root: SCNNode) {
        if root.childNode(withName: "htAVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreatBallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreatBallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreatBallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVDStone(on root: SCNNode) {
        if root.childNode(withName: "htAVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreatBallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreatBallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreatBallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVDBase(on root: SCNNode) {
        if root.childNode(withName: "htAVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreatBallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreatBallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreatBallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftGroundnutVineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundnutVineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABDBlooms(on: root)
        addABDStems(on: root)
        addABDLeaves(on: root)
        addABDBees(on: root)
        addABDDew(on: root)
        addABDGrass(on: root)
        addABDButterfly(on: root)
        addABDStone(on: root)
        addABDSoil(on: root)
        addABDCloth(on: root)
        addABDBase(on: root)
        addABDShadow(on: root)
        polishSoftGroundnutVineMossCrestMaterials(on: root)
    }

    private static func addABDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundnutVineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABDStems(on root: SCNNode) {
        if root.childNode(withName: "htABDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundnutVineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundnutVineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABDBees(on root: SCNNode) {
        if root.childNode(withName: "htABDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundnutVineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABDDew(on root: SCNNode) {
        if root.childNode(withName: "htABDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundnutVineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABDGrass(on root: SCNNode) {
        if root.childNode(withName: "htABDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundnutVineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundnutVineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABDStone(on root: SCNNode) {
        if root.childNode(withName: "htABDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundnutVineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABDSoil(on root: SCNNode) {
        if root.childNode(withName: "htABDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundnutVineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABDCloth(on root: SCNNode) {
        if root.childNode(withName: "htABDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundnutVineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABDBase(on root: SCNNode) {
        if root.childNode(withName: "htABDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundnutVineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABDShadow(on root: SCNNode) {
        if root.childNode(withName: "htABDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroundnutVineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundnutVineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

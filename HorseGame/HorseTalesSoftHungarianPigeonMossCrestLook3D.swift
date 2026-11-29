import SceneKit
import UIKit

/// Soft HT SoftHungarianPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHungarianPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPDBlooms(on: root)
        addBPDStems(on: root)
        addBPDLeaves(on: root)
        addBPDBees(on: root)
        addBPDDew(on: root)
        addBPDGrass(on: root)
        addBPDButterfly(on: root)
        addBPDStone(on: root)
        addBPDSoil(on: root)
        addBPDCloth(on: root)
        addBPDBase(on: root)
        addBPDShadow(on: root)
        polishSoftHungarianPigeonMossCrestMaterials(on: root)
    }

    private static func addBPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHungarianPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPDStems(on root: SCNNode) {
        if root.childNode(withName: "htBPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHungarianPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHungarianPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPDBees(on root: SCNNode) {
        if root.childNode(withName: "htBPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHungarianPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPDDew(on root: SCNNode) {
        if root.childNode(withName: "htBPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHungarianPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHungarianPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHungarianPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPDStone(on root: SCNNode) {
        if root.childNode(withName: "htBPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHungarianPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHungarianPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHungarianPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPDBase(on root: SCNNode) {
        if root.childNode(withName: "htBPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHungarianPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPDShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHungarianPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHungarianPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

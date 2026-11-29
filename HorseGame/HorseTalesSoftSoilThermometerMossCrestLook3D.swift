import SceneKit
import UIKit

/// Soft HT SoftSoilThermometerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoilThermometerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPDBlooms(on: root)
        addDPDStems(on: root)
        addDPDLeaves(on: root)
        addDPDBees(on: root)
        addDPDDew(on: root)
        addDPDGrass(on: root)
        addDPDButterfly(on: root)
        addDPDStone(on: root)
        addDPDSoil(on: root)
        addDPDCloth(on: root)
        addDPDBase(on: root)
        addDPDShadow(on: root)
        polishSoftSoilThermometerMossCrestMaterials(on: root)
    }

    private static func addDPDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoilThermometerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPDStems(on root: SCNNode) {
        if root.childNode(withName: "htDPDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoilThermometerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoilThermometerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPDBees(on root: SCNNode) {
        if root.childNode(withName: "htDPDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoilThermometerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPDDew(on root: SCNNode) {
        if root.childNode(withName: "htDPDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoilThermometerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoilThermometerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoilThermometerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPDStone(on root: SCNNode) {
        if root.childNode(withName: "htDPDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoilThermometerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoilThermometerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoilThermometerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPDBase(on root: SCNNode) {
        if root.childNode(withName: "htDPDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoilThermometerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSoilThermometerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoilThermometerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

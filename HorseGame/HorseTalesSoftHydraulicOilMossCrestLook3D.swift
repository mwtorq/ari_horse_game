import SceneKit
import UIKit

/// Soft HT SoftHydraulicOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHydraulicOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTDBlooms(on: root)
        addCTDStems(on: root)
        addCTDLeaves(on: root)
        addCTDBees(on: root)
        addCTDDew(on: root)
        addCTDGrass(on: root)
        addCTDButterfly(on: root)
        addCTDStone(on: root)
        addCTDSoil(on: root)
        addCTDCloth(on: root)
        addCTDBase(on: root)
        addCTDShadow(on: root)
        polishSoftHydraulicOilMossCrestMaterials(on: root)
    }

    private static func addCTDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHydraulicOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTDStems(on root: SCNNode) {
        if root.childNode(withName: "htCTDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHydraulicOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHydraulicOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTDBees(on root: SCNNode) {
        if root.childNode(withName: "htCTDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHydraulicOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTDDew(on root: SCNNode) {
        if root.childNode(withName: "htCTDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHydraulicOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHydraulicOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHydraulicOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTDStone(on root: SCNNode) {
        if root.childNode(withName: "htCTDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHydraulicOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHydraulicOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHydraulicOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTDBase(on root: SCNNode) {
        if root.childNode(withName: "htCTDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHydraulicOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHydraulicOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHydraulicOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

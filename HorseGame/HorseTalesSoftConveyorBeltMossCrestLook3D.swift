import SceneKit
import UIKit

/// Soft HT SoftConveyorBeltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConveyorBeltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBDBlooms(on: root)
        addCBDStems(on: root)
        addCBDLeaves(on: root)
        addCBDBees(on: root)
        addCBDDew(on: root)
        addCBDGrass(on: root)
        addCBDButterfly(on: root)
        addCBDStone(on: root)
        addCBDSoil(on: root)
        addCBDCloth(on: root)
        addCBDBase(on: root)
        addCBDShadow(on: root)
        polishSoftConveyorBeltMossCrestMaterials(on: root)
    }

    private static func addCBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softConveyorBeltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBDStems(on root: SCNNode) {
        if root.childNode(withName: "htCBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softConveyorBeltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softConveyorBeltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBDBees(on root: SCNNode) {
        if root.childNode(withName: "htCBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softConveyorBeltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBDDew(on root: SCNNode) {
        if root.childNode(withName: "htCBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softConveyorBeltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softConveyorBeltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softConveyorBeltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBDStone(on root: SCNNode) {
        if root.childNode(withName: "htCBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softConveyorBeltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softConveyorBeltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softConveyorBeltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBDBase(on root: SCNNode) {
        if root.childNode(withName: "htCBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softConveyorBeltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softConveyorBeltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConveyorBeltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

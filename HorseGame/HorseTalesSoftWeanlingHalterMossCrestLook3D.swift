import SceneKit
import UIKit

/// Soft HT SoftWeanlingHalterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeanlingHalterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZDBlooms(on: root)
        addFZDStems(on: root)
        addFZDLeaves(on: root)
        addFZDBees(on: root)
        addFZDDew(on: root)
        addFZDGrass(on: root)
        addFZDButterfly(on: root)
        addFZDStone(on: root)
        addFZDSoil(on: root)
        addFZDCloth(on: root)
        addFZDBase(on: root)
        addFZDShadow(on: root)
        polishSoftWeanlingHalterMossCrestMaterials(on: root)
    }

    private static func addFZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeanlingHalterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZDStems(on root: SCNNode) {
        if root.childNode(withName: "htFZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeanlingHalterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeanlingHalterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZDBees(on root: SCNNode) {
        if root.childNode(withName: "htFZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeanlingHalterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZDDew(on root: SCNNode) {
        if root.childNode(withName: "htFZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeanlingHalterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeanlingHalterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeanlingHalterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZDStone(on root: SCNNode) {
        if root.childNode(withName: "htFZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeanlingHalterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeanlingHalterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeanlingHalterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZDBase(on root: SCNNode) {
        if root.childNode(withName: "htFZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeanlingHalterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeanlingHalterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeanlingHalterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftLinimentShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLinimentShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUDBlooms(on: root)
        addFUDStems(on: root)
        addFUDLeaves(on: root)
        addFUDBees(on: root)
        addFUDDew(on: root)
        addFUDGrass(on: root)
        addFUDButterfly(on: root)
        addFUDStone(on: root)
        addFUDSoil(on: root)
        addFUDCloth(on: root)
        addFUDBase(on: root)
        addFUDShadow(on: root)
        polishSoftLinimentShowMossCrestMaterials(on: root)
    }

    private static func addFUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLinimentShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUDStems(on root: SCNNode) {
        if root.childNode(withName: "htFUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLinimentShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLinimentShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUDBees(on root: SCNNode) {
        if root.childNode(withName: "htFUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLinimentShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUDDew(on root: SCNNode) {
        if root.childNode(withName: "htFUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLinimentShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLinimentShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLinimentShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUDStone(on root: SCNNode) {
        if root.childNode(withName: "htFUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLinimentShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLinimentShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLinimentShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUDBase(on root: SCNNode) {
        if root.childNode(withName: "htFUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLinimentShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLinimentShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLinimentShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

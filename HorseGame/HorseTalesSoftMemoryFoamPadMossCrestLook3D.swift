import SceneKit
import UIKit

/// Soft HT SoftMemoryFoamPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMemoryFoamPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUDBlooms(on: root)
        addBUDStems(on: root)
        addBUDLeaves(on: root)
        addBUDBees(on: root)
        addBUDDew(on: root)
        addBUDGrass(on: root)
        addBUDButterfly(on: root)
        addBUDStone(on: root)
        addBUDSoil(on: root)
        addBUDCloth(on: root)
        addBUDBase(on: root)
        addBUDShadow(on: root)
        polishSoftMemoryFoamPadMossCrestMaterials(on: root)
    }

    private static func addBUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMemoryFoamPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUDStems(on root: SCNNode) {
        if root.childNode(withName: "htBUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMemoryFoamPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMemoryFoamPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUDBees(on root: SCNNode) {
        if root.childNode(withName: "htBUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMemoryFoamPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUDDew(on root: SCNNode) {
        if root.childNode(withName: "htBUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMemoryFoamPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMemoryFoamPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMemoryFoamPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUDStone(on root: SCNNode) {
        if root.childNode(withName: "htBUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMemoryFoamPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMemoryFoamPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMemoryFoamPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUDBase(on root: SCNNode) {
        if root.childNode(withName: "htBUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMemoryFoamPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUDShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMemoryFoamPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMemoryFoamPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

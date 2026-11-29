import SceneKit
import UIKit

/// Soft HT SoftCatDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGDBlooms(on: root)
        addBGDStems(on: root)
        addBGDLeaves(on: root)
        addBGDBees(on: root)
        addBGDDew(on: root)
        addBGDGrass(on: root)
        addBGDButterfly(on: root)
        addBGDStone(on: root)
        addBGDSoil(on: root)
        addBGDCloth(on: root)
        addBGDBase(on: root)
        addBGDShadow(on: root)
        polishSoftCatDoorMossCrestMaterials(on: root)
    }

    private static func addBGDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGDStems(on root: SCNNode) {
        if root.childNode(withName: "htBGDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGDBees(on root: SCNNode) {
        if root.childNode(withName: "htBGDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGDDew(on root: SCNNode) {
        if root.childNode(withName: "htBGDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGDStone(on root: SCNNode) {
        if root.childNode(withName: "htBGDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGDBase(on root: SCNNode) {
        if root.childNode(withName: "htBGDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

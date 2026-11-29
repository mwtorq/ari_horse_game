import SceneKit
import UIKit

/// Soft HT SoftChamomileCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChamomileCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChqBlooms(on: root)
        addChqStems(on: root)
        addChqLeaves(on: root)
        addChqBees(on: root)
        addChqDew(on: root)
        addChqGrass(on: root)
        addChqButterfly(on: root)
        addChqStone(on: root)
        addChqSoil(on: root)
        addChqCloth(on: root)
        addChqBase(on: root)
        addChqShadow(on: root)
        polishSoftChamomileCrestMaterials(on: root)
    }

    private static func addChqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChamomileCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChqStems(on root: SCNNode) {
        if root.childNode(withName: "htChqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChamomileCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChamomileCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChqBees(on root: SCNNode) {
        if root.childNode(withName: "htChqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChamomileCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChqDew(on root: SCNNode) {
        if root.childNode(withName: "htChqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChamomileCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChqGrass(on root: SCNNode) {
        if root.childNode(withName: "htChqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChamomileCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChamomileCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChqStone(on root: SCNNode) {
        if root.childNode(withName: "htChqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChamomileCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChqSoil(on root: SCNNode) {
        if root.childNode(withName: "htChqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChamomileCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChqCloth(on root: SCNNode) {
        if root.childNode(withName: "htChqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChamomileCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChqBase(on root: SCNNode) {
        if root.childNode(withName: "htChqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChamomileCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChqShadow(on root: SCNNode) {
        if root.childNode(withName: "htChqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChamomileCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChamomileCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

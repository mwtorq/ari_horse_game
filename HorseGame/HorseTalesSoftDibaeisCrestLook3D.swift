import SceneKit
import UIKit

/// Soft HT SoftDibaeisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDibaeisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBmiBlooms(on: root)
        addBmiStems(on: root)
        addBmiLeaves(on: root)
        addBmiBees(on: root)
        addBmiDew(on: root)
        addBmiGrass(on: root)
        addBmiButterfly(on: root)
        addBmiStone(on: root)
        addBmiSoil(on: root)
        addBmiCloth(on: root)
        addBmiBase(on: root)
        addBmiShadow(on: root)
        polishSoftDibaeisCrestMaterials(on: root)
    }

    private static func addBmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDibaeisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmiStems(on root: SCNNode) {
        if root.childNode(withName: "htBmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDibaeisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDibaeisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBmiBees(on root: SCNNode) {
        if root.childNode(withName: "htBmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDibaeisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmiDew(on root: SCNNode) {
        if root.childNode(withName: "htBmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDibaeisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDibaeisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDibaeisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmiStone(on root: SCNNode) {
        if root.childNode(withName: "htBmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDibaeisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDibaeisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDibaeisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmiBase(on root: SCNNode) {
        if root.childNode(withName: "htBmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDibaeisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDibaeisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDibaeisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

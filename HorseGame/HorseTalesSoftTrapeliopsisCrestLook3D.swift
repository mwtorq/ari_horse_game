import SceneKit
import UIKit

/// Soft HT SoftTrapeliopsisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrapeliopsisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDmiBlooms(on: root)
        addDmiStems(on: root)
        addDmiLeaves(on: root)
        addDmiBees(on: root)
        addDmiDew(on: root)
        addDmiGrass(on: root)
        addDmiButterfly(on: root)
        addDmiStone(on: root)
        addDmiSoil(on: root)
        addDmiCloth(on: root)
        addDmiBase(on: root)
        addDmiShadow(on: root)
        polishSoftTrapeliopsisCrestMaterials(on: root)
    }

    private static func addDmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrapeliopsisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmiStems(on root: SCNNode) {
        if root.childNode(withName: "htDmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrapeliopsisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrapeliopsisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDmiBees(on root: SCNNode) {
        if root.childNode(withName: "htDmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrapeliopsisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmiDew(on root: SCNNode) {
        if root.childNode(withName: "htDmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrapeliopsisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrapeliopsisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrapeliopsisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmiStone(on root: SCNNode) {
        if root.childNode(withName: "htDmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrapeliopsisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrapeliopsisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrapeliopsisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmiBase(on root: SCNNode) {
        if root.childNode(withName: "htDmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrapeliopsisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrapeliopsisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrapeliopsisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftHollyhockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHollyhockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTmiBlooms(on: root)
        addTmiStems(on: root)
        addTmiLeaves(on: root)
        addTmiBees(on: root)
        addTmiDew(on: root)
        addTmiGrass(on: root)
        addTmiButterfly(on: root)
        addTmiStone(on: root)
        addTmiSoil(on: root)
        addTmiCloth(on: root)
        addTmiBase(on: root)
        addTmiShadow(on: root)
        polishSoftHollyhockMossCrestMaterials(on: root)
    }

    private static func addTmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHollyhockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmiStems(on root: SCNNode) {
        if root.childNode(withName: "htTmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHollyhockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHollyhockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTmiBees(on root: SCNNode) {
        if root.childNode(withName: "htTmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHollyhockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmiDew(on root: SCNNode) {
        if root.childNode(withName: "htTmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHollyhockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHollyhockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHollyhockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmiStone(on root: SCNNode) {
        if root.childNode(withName: "htTmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHollyhockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHollyhockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHollyhockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmiBase(on root: SCNNode) {
        if root.childNode(withName: "htTmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHollyhockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHollyhockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHollyhockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

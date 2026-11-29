import SceneKit
import UIKit

/// Soft HT SoftRhyoliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhyoliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBouBlooms(on: root)
        addBouStems(on: root)
        addBouLeaves(on: root)
        addBouBees(on: root)
        addBouDew(on: root)
        addBouGrass(on: root)
        addBouButterfly(on: root)
        addBouStone(on: root)
        addBouSoil(on: root)
        addBouCloth(on: root)
        addBouBase(on: root)
        addBouShadow(on: root)
        polishSoftRhyoliteMossCrestMaterials(on: root)
    }

    private static func addBouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhyoliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBouStems(on root: SCNNode) {
        if root.childNode(withName: "htBouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhyoliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhyoliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBouBees(on root: SCNNode) {
        if root.childNode(withName: "htBouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhyoliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBouDew(on root: SCNNode) {
        if root.childNode(withName: "htBouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhyoliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBouGrass(on root: SCNNode) {
        if root.childNode(withName: "htBouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhyoliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhyoliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBouStone(on root: SCNNode) {
        if root.childNode(withName: "htBouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhyoliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBouSoil(on root: SCNNode) {
        if root.childNode(withName: "htBouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRhyoliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBouCloth(on root: SCNNode) {
        if root.childNode(withName: "htBouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRhyoliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBouBase(on root: SCNNode) {
        if root.childNode(withName: "htBouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRhyoliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBouShadow(on root: SCNNode) {
        if root.childNode(withName: "htBouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBouShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRhyoliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhyoliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

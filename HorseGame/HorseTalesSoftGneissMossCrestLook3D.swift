import SceneKit
import UIKit

/// Soft HT SoftGneissMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGneissMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJouBlooms(on: root)
        addJouStems(on: root)
        addJouLeaves(on: root)
        addJouBees(on: root)
        addJouDew(on: root)
        addJouGrass(on: root)
        addJouButterfly(on: root)
        addJouStone(on: root)
        addJouSoil(on: root)
        addJouCloth(on: root)
        addJouBase(on: root)
        addJouShadow(on: root)
        polishSoftGneissMossCrestMaterials(on: root)
    }

    private static func addJouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGneissMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJouStems(on root: SCNNode) {
        if root.childNode(withName: "htJouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGneissMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGneissMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJouBees(on root: SCNNode) {
        if root.childNode(withName: "htJouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGneissMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJouDew(on root: SCNNode) {
        if root.childNode(withName: "htJouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGneissMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJouGrass(on root: SCNNode) {
        if root.childNode(withName: "htJouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGneissMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGneissMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJouStone(on root: SCNNode) {
        if root.childNode(withName: "htJouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGneissMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJouSoil(on root: SCNNode) {
        if root.childNode(withName: "htJouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGneissMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJouCloth(on root: SCNNode) {
        if root.childNode(withName: "htJouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGneissMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJouBase(on root: SCNNode) {
        if root.childNode(withName: "htJouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGneissMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJouShadow(on root: SCNNode) {
        if root.childNode(withName: "htJouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJouShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGneissMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGneissMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

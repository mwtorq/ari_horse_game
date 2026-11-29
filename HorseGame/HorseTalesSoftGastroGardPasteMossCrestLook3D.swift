import SceneKit
import UIKit

/// Soft HT SoftGastroGardPasteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGastroGardPasteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEABlooms(on: root)
        addFEAStems(on: root)
        addFEALeaves(on: root)
        addFEABees(on: root)
        addFEADew(on: root)
        addFEAGrass(on: root)
        addFEAButterfly(on: root)
        addFEAStone(on: root)
        addFEASoil(on: root)
        addFEACloth(on: root)
        addFEABase(on: root)
        addFEAShadow(on: root)
        polishSoftGastroGardPasteMossCrestMaterials(on: root)
    }

    private static func addFEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGastroGardPasteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEAStems(on root: SCNNode) {
        if root.childNode(withName: "htFEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGastroGardPasteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGastroGardPasteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEABees(on root: SCNNode) {
        if root.childNode(withName: "htFEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGastroGardPasteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEADew(on root: SCNNode) {
        if root.childNode(withName: "htFEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGastroGardPasteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGastroGardPasteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGastroGardPasteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEAStone(on root: SCNNode) {
        if root.childNode(withName: "htFEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGastroGardPasteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEASoil(on root: SCNNode) {
        if root.childNode(withName: "htFEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGastroGardPasteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEACloth(on root: SCNNode) {
        if root.childNode(withName: "htFEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGastroGardPasteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEABase(on root: SCNNode) {
        if root.childNode(withName: "htFEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGastroGardPasteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGastroGardPasteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGastroGardPasteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftDieSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDieSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFABlooms(on: root)
        addEFAStems(on: root)
        addEFALeaves(on: root)
        addEFABees(on: root)
        addEFADew(on: root)
        addEFAGrass(on: root)
        addEFAButterfly(on: root)
        addEFAStone(on: root)
        addEFASoil(on: root)
        addEFACloth(on: root)
        addEFABase(on: root)
        addEFAShadow(on: root)
        polishSoftDieSetMossCrestMaterials(on: root)
    }

    private static func addEFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDieSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFAStems(on root: SCNNode) {
        if root.childNode(withName: "htEFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDieSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDieSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFABees(on root: SCNNode) {
        if root.childNode(withName: "htEFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDieSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFADew(on root: SCNNode) {
        if root.childNode(withName: "htEFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDieSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDieSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDieSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFAStone(on root: SCNNode) {
        if root.childNode(withName: "htEFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDieSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFASoil(on root: SCNNode) {
        if root.childNode(withName: "htEFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDieSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFACloth(on root: SCNNode) {
        if root.childNode(withName: "htEFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDieSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFABase(on root: SCNNode) {
        if root.childNode(withName: "htEFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDieSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDieSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDieSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

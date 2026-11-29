import SceneKit
import UIKit

/// Soft HT SoftChervilCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChervilCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChwBlooms(on: root)
        addChwStems(on: root)
        addChwLeaves(on: root)
        addChwBees(on: root)
        addChwDew(on: root)
        addChwGrass(on: root)
        addChwButterfly(on: root)
        addChwStone(on: root)
        addChwSoil(on: root)
        addChwCloth(on: root)
        addChwBase(on: root)
        addChwShadow(on: root)
        polishSoftChervilCrestMaterials(on: root)
    }

    private static func addChwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChervilCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChwStems(on root: SCNNode) {
        if root.childNode(withName: "htChwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChervilCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChervilCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChwBees(on root: SCNNode) {
        if root.childNode(withName: "htChwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChervilCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChwDew(on root: SCNNode) {
        if root.childNode(withName: "htChwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChervilCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChwGrass(on root: SCNNode) {
        if root.childNode(withName: "htChwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChervilCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChervilCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChwStone(on root: SCNNode) {
        if root.childNode(withName: "htChwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChervilCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChwSoil(on root: SCNNode) {
        if root.childNode(withName: "htChwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChervilCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChwCloth(on root: SCNNode) {
        if root.childNode(withName: "htChwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChervilCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChwBase(on root: SCNNode) {
        if root.childNode(withName: "htChwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChervilCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChwShadow(on root: SCNNode) {
        if root.childNode(withName: "htChwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChervilCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChervilCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

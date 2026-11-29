import SceneKit
import UIKit

/// Soft HT SoftHairyGramaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairyGramaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUppBlooms(on: root)
        addUppStems(on: root)
        addUppLeaves(on: root)
        addUppBees(on: root)
        addUppDew(on: root)
        addUppGrass(on: root)
        addUppButterfly(on: root)
        addUppStone(on: root)
        addUppSoil(on: root)
        addUppCloth(on: root)
        addUppBase(on: root)
        addUppShadow(on: root)
        polishSoftHairyGramaCrestMaterials(on: root)
    }

    private static func addUppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairyGramaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUppStems(on root: SCNNode) {
        if root.childNode(withName: "htUppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairyGramaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairyGramaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUppBees(on root: SCNNode) {
        if root.childNode(withName: "htUppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairyGramaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUppDew(on root: SCNNode) {
        if root.childNode(withName: "htUppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairyGramaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUppGrass(on root: SCNNode) {
        if root.childNode(withName: "htUppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairyGramaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairyGramaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUppStone(on root: SCNNode) {
        if root.childNode(withName: "htUppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairyGramaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUppSoil(on root: SCNNode) {
        if root.childNode(withName: "htUppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairyGramaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUppCloth(on root: SCNNode) {
        if root.childNode(withName: "htUppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairyGramaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUppBase(on root: SCNNode) {
        if root.childNode(withName: "htUppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairyGramaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUppShadow(on root: SCNNode) {
        if root.childNode(withName: "htUppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUppShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairyGramaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairyGramaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

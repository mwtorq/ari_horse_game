import SceneKit
import UIKit

/// Soft HT SoftJoePyeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoePyeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRhwBlooms(on: root)
        addRhwStems(on: root)
        addRhwLeaves(on: root)
        addRhwBees(on: root)
        addRhwDew(on: root)
        addRhwGrass(on: root)
        addRhwButterfly(on: root)
        addRhwStone(on: root)
        addRhwSoil(on: root)
        addRhwCloth(on: root)
        addRhwBase(on: root)
        addRhwShadow(on: root)
        polishSoftJoePyeMossCrestMaterials(on: root)
    }

    private static func addRhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoePyeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhwStems(on root: SCNNode) {
        if root.childNode(withName: "htRhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoePyeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoePyeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRhwBees(on root: SCNNode) {
        if root.childNode(withName: "htRhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoePyeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhwDew(on root: SCNNode) {
        if root.childNode(withName: "htRhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoePyeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoePyeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoePyeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhwStone(on root: SCNNode) {
        if root.childNode(withName: "htRhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoePyeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJoePyeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJoePyeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhwBase(on root: SCNNode) {
        if root.childNode(withName: "htRhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJoePyeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softJoePyeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoePyeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

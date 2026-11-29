import SceneKit
import UIKit

/// Soft HT SoftSilageForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilageForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLZBlooms(on: root)
        addDLZStems(on: root)
        addDLZLeaves(on: root)
        addDLZBees(on: root)
        addDLZDew(on: root)
        addDLZGrass(on: root)
        addDLZButterfly(on: root)
        addDLZStone(on: root)
        addDLZSoil(on: root)
        addDLZCloth(on: root)
        addDLZBase(on: root)
        addDLZShadow(on: root)
        polishSoftSilageForkMossCrestMaterials(on: root)
    }

    private static func addDLZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilageForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLZStems(on root: SCNNode) {
        if root.childNode(withName: "htDLZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilageForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilageForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLZBees(on root: SCNNode) {
        if root.childNode(withName: "htDLZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilageForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLZDew(on root: SCNNode) {
        if root.childNode(withName: "htDLZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilageForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilageForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilageForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLZStone(on root: SCNNode) {
        if root.childNode(withName: "htDLZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilageForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSilageForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSilageForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLZBase(on root: SCNNode) {
        if root.childNode(withName: "htDLZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSilageForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSilageForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilageForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftLemongrassRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemongrassRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGQBlooms(on: root)
        addAGQStems(on: root)
        addAGQLeaves(on: root)
        addAGQBees(on: root)
        addAGQDew(on: root)
        addAGQGrass(on: root)
        addAGQButterfly(on: root)
        addAGQStone(on: root)
        addAGQSoil(on: root)
        addAGQCloth(on: root)
        addAGQBase(on: root)
        addAGQShadow(on: root)
        polishSoftLemongrassRowMossCrestMaterials(on: root)
    }

    private static func addAGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemongrassRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGQStems(on root: SCNNode) {
        if root.childNode(withName: "htAGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemongrassRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemongrassRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGQBees(on root: SCNNode) {
        if root.childNode(withName: "htAGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemongrassRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGQDew(on root: SCNNode) {
        if root.childNode(withName: "htAGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemongrassRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemongrassRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemongrassRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGQStone(on root: SCNNode) {
        if root.childNode(withName: "htAGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemongrassRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLemongrassRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLemongrassRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGQBase(on root: SCNNode) {
        if root.childNode(withName: "htAGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLemongrassRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLemongrassRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemongrassRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

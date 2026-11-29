import SceneKit
import UIKit

/// Soft HT SoftPelhamBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPelhamBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWQBlooms(on: root)
        addAWQStems(on: root)
        addAWQLeaves(on: root)
        addAWQBees(on: root)
        addAWQDew(on: root)
        addAWQGrass(on: root)
        addAWQButterfly(on: root)
        addAWQStone(on: root)
        addAWQSoil(on: root)
        addAWQCloth(on: root)
        addAWQBase(on: root)
        addAWQShadow(on: root)
        polishSoftPelhamBitMossCrestMaterials(on: root)
    }

    private static func addAWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPelhamBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWQStems(on root: SCNNode) {
        if root.childNode(withName: "htAWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPelhamBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPelhamBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWQBees(on root: SCNNode) {
        if root.childNode(withName: "htAWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPelhamBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWQDew(on root: SCNNode) {
        if root.childNode(withName: "htAWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPelhamBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPelhamBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPelhamBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWQStone(on root: SCNNode) {
        if root.childNode(withName: "htAWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPelhamBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPelhamBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPelhamBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWQBase(on root: SCNNode) {
        if root.childNode(withName: "htAWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPelhamBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPelhamBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPelhamBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

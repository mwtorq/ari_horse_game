import SceneKit
import UIKit

/// Soft HT SoftShoeHornMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeHornMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZNBlooms(on: root)
        addDZNStems(on: root)
        addDZNLeaves(on: root)
        addDZNBees(on: root)
        addDZNDew(on: root)
        addDZNGrass(on: root)
        addDZNButterfly(on: root)
        addDZNStone(on: root)
        addDZNSoil(on: root)
        addDZNCloth(on: root)
        addDZNBase(on: root)
        addDZNShadow(on: root)
        polishSoftShoeHornMossCrestMaterials(on: root)
    }

    private static func addDZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeHornMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZNStems(on root: SCNNode) {
        if root.childNode(withName: "htDZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeHornMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeHornMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZNBees(on root: SCNNode) {
        if root.childNode(withName: "htDZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeHornMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZNDew(on root: SCNNode) {
        if root.childNode(withName: "htDZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeHornMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeHornMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeHornMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZNStone(on root: SCNNode) {
        if root.childNode(withName: "htDZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeHornMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShoeHornMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShoeHornMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZNBase(on root: SCNNode) {
        if root.childNode(withName: "htDZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShoeHornMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShoeHornMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeHornMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

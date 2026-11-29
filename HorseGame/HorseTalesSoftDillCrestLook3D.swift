import SceneKit
import UIKit

/// Soft HT SoftDillCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDillCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDilBlooms(on: root)
        addDilStems(on: root)
        addDilLeaves(on: root)
        addDilBees(on: root)
        addDilDew(on: root)
        addDilGrass(on: root)
        addDilButterfly(on: root)
        addDilStone(on: root)
        addDilSoil(on: root)
        addDilCloth(on: root)
        addDilBase(on: root)
        addDilShadow(on: root)
        polishSoftDillCrestMaterials(on: root)
    }

    private static func addDilBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDilBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDillCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDilStems(on root: SCNNode) {
        if root.childNode(withName: "htDilStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDillCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDilLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDilLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDillCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDilBees(on root: SCNNode) {
        if root.childNode(withName: "htDilBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDillCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDilDew(on root: SCNNode) {
        if root.childNode(withName: "htDilDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDillCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDilGrass(on root: SCNNode) {
        if root.childNode(withName: "htDilGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDillCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDilButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDilButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDillCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDilStone(on root: SCNNode) {
        if root.childNode(withName: "htDilStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDillCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDilSoil(on root: SCNNode) {
        if root.childNode(withName: "htDilSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDillCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDilCloth(on root: SCNNode) {
        if root.childNode(withName: "htDilCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDillCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDilBase(on root: SCNNode) {
        if root.childNode(withName: "htDilBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDillCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDilShadow(on root: SCNNode) {
        if root.childNode(withName: "htDilShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDilShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDillCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDillCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

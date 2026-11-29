import SceneKit
import UIKit

/// Soft HT SoftHayloftPlankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftPlankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTHBlooms(on: root)
        addGTHStems(on: root)
        addGTHLeaves(on: root)
        addGTHBees(on: root)
        addGTHDew(on: root)
        addGTHGrass(on: root)
        addGTHButterfly(on: root)
        addGTHStone(on: root)
        addGTHSoil(on: root)
        addGTHCloth(on: root)
        addGTHBase(on: root)
        addGTHShadow(on: root)
        polishSoftHayloftPlankMossCrestMaterials(on: root)
    }

    private static func addGTHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftPlankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTHStems(on root: SCNNode) {
        if root.childNode(withName: "htGTHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftPlankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftPlankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTHBees(on root: SCNNode) {
        if root.childNode(withName: "htGTHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftPlankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTHDew(on root: SCNNode) {
        if root.childNode(withName: "htGTHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftPlankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftPlankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftPlankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTHStone(on root: SCNNode) {
        if root.childNode(withName: "htGTHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftPlankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftPlankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftPlankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTHBase(on root: SCNNode) {
        if root.childNode(withName: "htGTHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftPlankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHayloftPlankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftPlankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

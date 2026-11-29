import SceneKit
import UIKit

/// Soft HT SoftDryingRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryingRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHmkBlooms(on: root)
        addHmkStems(on: root)
        addHmkLeaves(on: root)
        addHmkBees(on: root)
        addHmkDew(on: root)
        addHmkGrass(on: root)
        addHmkButterfly(on: root)
        addHmkStone(on: root)
        addHmkSoil(on: root)
        addHmkCloth(on: root)
        addHmkBase(on: root)
        addHmkShadow(on: root)
        polishSoftDryingRackMossCrestMaterials(on: root)
    }

    private static func addHmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryingRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmkStems(on root: SCNNode) {
        if root.childNode(withName: "htHmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryingRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryingRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmkBees(on root: SCNNode) {
        if root.childNode(withName: "htHmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryingRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmkDew(on root: SCNNode) {
        if root.childNode(withName: "htHmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryingRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryingRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryingRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmkStone(on root: SCNNode) {
        if root.childNode(withName: "htHmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryingRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDryingRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDryingRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmkBase(on root: SCNNode) {
        if root.childNode(withName: "htHmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDryingRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmkShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDryingRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryingRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

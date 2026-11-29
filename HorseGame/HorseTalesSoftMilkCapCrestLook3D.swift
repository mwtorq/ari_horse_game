import SceneKit
import UIKit

/// Soft HT SoftMilkCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMlkBlooms(on: root)
        addMlkStems(on: root)
        addMlkLeaves(on: root)
        addMlkBees(on: root)
        addMlkDew(on: root)
        addMlkGrass(on: root)
        addMlkButterfly(on: root)
        addMlkStone(on: root)
        addMlkSoil(on: root)
        addMlkCloth(on: root)
        addMlkBase(on: root)
        addMlkShadow(on: root)
        polishSoftMilkCapCrestMaterials(on: root)
    }

    private static func addMlkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMlkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlkStems(on root: SCNNode) {
        if root.childNode(withName: "htMlkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMlkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMlkBees(on root: SCNNode) {
        if root.childNode(withName: "htMlkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlkDew(on root: SCNNode) {
        if root.childNode(withName: "htMlkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMlkGrass(on root: SCNNode) {
        if root.childNode(withName: "htMlkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMlkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMlkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMlkStone(on root: SCNNode) {
        if root.childNode(withName: "htMlkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMlkSoil(on root: SCNNode) {
        if root.childNode(withName: "htMlkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlkCloth(on root: SCNNode) {
        if root.childNode(withName: "htMlkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlkBase(on root: SCNNode) {
        if root.childNode(withName: "htMlkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMlkShadow(on root: SCNNode) {
        if root.childNode(withName: "htMlkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMlkShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

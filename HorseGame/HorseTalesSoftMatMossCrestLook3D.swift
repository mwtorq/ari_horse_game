import SceneKit
import UIKit

/// Soft HT SoftMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbbBlooms(on: root)
        addMbbStems(on: root)
        addMbbLeaves(on: root)
        addMbbBees(on: root)
        addMbbDew(on: root)
        addMbbGrass(on: root)
        addMbbButterfly(on: root)
        addMbbStone(on: root)
        addMbbSoil(on: root)
        addMbbCloth(on: root)
        addMbbBase(on: root)
        addMbbShadow(on: root)
        polishSoftMatMossCrestMaterials(on: root)
    }

    private static func addMbbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbbStems(on root: SCNNode) {
        if root.childNode(withName: "htMbbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbbBees(on root: SCNNode) {
        if root.childNode(withName: "htMbbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbbDew(on root: SCNNode) {
        if root.childNode(withName: "htMbbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbbGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbbStone(on root: SCNNode) {
        if root.childNode(withName: "htMbbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbbSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbbCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbbBase(on root: SCNNode) {
        if root.childNode(withName: "htMbbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbbShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbbShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

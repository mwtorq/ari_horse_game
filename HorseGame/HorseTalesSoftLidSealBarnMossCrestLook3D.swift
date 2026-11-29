import SceneKit
import UIKit

/// Soft HT SoftLidSealBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidSealBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAPBlooms(on: root)
        addKAPStems(on: root)
        addKAPLeaves(on: root)
        addKAPBees(on: root)
        addKAPDew(on: root)
        addKAPGrass(on: root)
        addKAPButterfly(on: root)
        addKAPStone(on: root)
        addKAPSoil(on: root)
        addKAPCloth(on: root)
        addKAPBase(on: root)
        addKAPShadow(on: root)
        polishSoftLidSealBarnMossCrestMaterials(on: root)
    }

    private static func addKAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidSealBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAPStems(on root: SCNNode) {
        if root.childNode(withName: "htKAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidSealBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidSealBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAPBees(on root: SCNNode) {
        if root.childNode(withName: "htKAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidSealBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAPDew(on root: SCNNode) {
        if root.childNode(withName: "htKAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidSealBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidSealBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidSealBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAPStone(on root: SCNNode) {
        if root.childNode(withName: "htKAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidSealBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLidSealBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLidSealBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAPBase(on root: SCNNode) {
        if root.childNode(withName: "htKAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLidSealBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLidSealBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidSealBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

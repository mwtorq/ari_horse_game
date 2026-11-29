import SceneKit
import UIKit

/// Soft HT SoftPotatoPlanterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPotatoPlanterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAPBlooms(on: root)
        addCAPStems(on: root)
        addCAPLeaves(on: root)
        addCAPBees(on: root)
        addCAPDew(on: root)
        addCAPGrass(on: root)
        addCAPButterfly(on: root)
        addCAPStone(on: root)
        addCAPSoil(on: root)
        addCAPCloth(on: root)
        addCAPBase(on: root)
        addCAPShadow(on: root)
        polishSoftPotatoPlanterMossCrestMaterials(on: root)
    }

    private static func addCAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPotatoPlanterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAPStems(on root: SCNNode) {
        if root.childNode(withName: "htCAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPotatoPlanterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPotatoPlanterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAPBees(on root: SCNNode) {
        if root.childNode(withName: "htCAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPotatoPlanterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAPDew(on root: SCNNode) {
        if root.childNode(withName: "htCAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPotatoPlanterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPotatoPlanterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPotatoPlanterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAPStone(on root: SCNNode) {
        if root.childNode(withName: "htCAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPotatoPlanterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPotatoPlanterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPotatoPlanterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAPBase(on root: SCNNode) {
        if root.childNode(withName: "htCAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPotatoPlanterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPotatoPlanterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPotatoPlanterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

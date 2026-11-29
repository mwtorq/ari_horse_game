import SceneKit
import UIKit

/// Soft HT SoftCoinLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoinLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCojBlooms(on: root)
        addCojStems(on: root)
        addCojLeaves(on: root)
        addCojBees(on: root)
        addCojDew(on: root)
        addCojGrass(on: root)
        addCojButterfly(on: root)
        addCojStone(on: root)
        addCojSoil(on: root)
        addCojCloth(on: root)
        addCojBase(on: root)
        addCojShadow(on: root)
        polishSoftCoinLichenCrestMaterials(on: root)
    }

    private static func addCojBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCojBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoinLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCojStems(on root: SCNNode) {
        if root.childNode(withName: "htCojStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoinLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCojLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCojLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoinLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCojBees(on root: SCNNode) {
        if root.childNode(withName: "htCojBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoinLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCojDew(on root: SCNNode) {
        if root.childNode(withName: "htCojDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoinLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCojGrass(on root: SCNNode) {
        if root.childNode(withName: "htCojGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoinLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCojButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCojButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoinLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCojStone(on root: SCNNode) {
        if root.childNode(withName: "htCojStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoinLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCojSoil(on root: SCNNode) {
        if root.childNode(withName: "htCojSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoinLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCojCloth(on root: SCNNode) {
        if root.childNode(withName: "htCojCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoinLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCojBase(on root: SCNNode) {
        if root.childNode(withName: "htCojBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoinLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCojShadow(on root: SCNNode) {
        if root.childNode(withName: "htCojShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCojShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoinLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoinLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

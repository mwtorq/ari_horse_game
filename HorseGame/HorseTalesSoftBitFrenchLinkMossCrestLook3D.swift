import SceneKit
import UIKit

/// Soft HT SoftBitFrenchLinkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitFrenchLinkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZCBlooms(on: root)
        addHZCStems(on: root)
        addHZCLeaves(on: root)
        addHZCBees(on: root)
        addHZCDew(on: root)
        addHZCGrass(on: root)
        addHZCButterfly(on: root)
        addHZCStone(on: root)
        addHZCSoil(on: root)
        addHZCCloth(on: root)
        addHZCBase(on: root)
        addHZCShadow(on: root)
        polishSoftBitFrenchLinkMossCrestMaterials(on: root)
    }

    private static func addHZCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitFrenchLinkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZCStems(on root: SCNNode) {
        if root.childNode(withName: "htHZCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitFrenchLinkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitFrenchLinkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZCBees(on root: SCNNode) {
        if root.childNode(withName: "htHZCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitFrenchLinkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZCDew(on root: SCNNode) {
        if root.childNode(withName: "htHZCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitFrenchLinkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitFrenchLinkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitFrenchLinkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZCStone(on root: SCNNode) {
        if root.childNode(withName: "htHZCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitFrenchLinkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitFrenchLinkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitFrenchLinkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZCBase(on root: SCNNode) {
        if root.childNode(withName: "htHZCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitFrenchLinkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBitFrenchLinkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitFrenchLinkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

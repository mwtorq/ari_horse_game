import SceneKit
import UIKit

/// Soft HT SoftTackShopHelmetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopHelmetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAQBlooms(on: root)
        addHAQStems(on: root)
        addHAQLeaves(on: root)
        addHAQBees(on: root)
        addHAQDew(on: root)
        addHAQGrass(on: root)
        addHAQButterfly(on: root)
        addHAQStone(on: root)
        addHAQSoil(on: root)
        addHAQCloth(on: root)
        addHAQBase(on: root)
        addHAQShadow(on: root)
        polishSoftTackShopHelmetMossCrestMaterials(on: root)
    }

    private static func addHAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopHelmetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAQStems(on root: SCNNode) {
        if root.childNode(withName: "htHAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopHelmetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopHelmetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAQBees(on root: SCNNode) {
        if root.childNode(withName: "htHAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopHelmetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAQDew(on root: SCNNode) {
        if root.childNode(withName: "htHAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopHelmetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopHelmetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopHelmetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAQStone(on root: SCNNode) {
        if root.childNode(withName: "htHAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopHelmetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopHelmetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopHelmetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAQBase(on root: SCNNode) {
        if root.childNode(withName: "htHAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopHelmetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopHelmetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopHelmetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

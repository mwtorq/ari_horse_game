import SceneKit
import UIKit

/// Soft HT SoftTackShopRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAGBlooms(on: root)
        addHAGStems(on: root)
        addHAGLeaves(on: root)
        addHAGBees(on: root)
        addHAGDew(on: root)
        addHAGGrass(on: root)
        addHAGButterfly(on: root)
        addHAGStone(on: root)
        addHAGSoil(on: root)
        addHAGCloth(on: root)
        addHAGBase(on: root)
        addHAGShadow(on: root)
        polishSoftTackShopRackMossCrestMaterials(on: root)
    }

    private static func addHAGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAGStems(on root: SCNNode) {
        if root.childNode(withName: "htHAGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAGBees(on root: SCNNode) {
        if root.childNode(withName: "htHAGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAGDew(on root: SCNNode) {
        if root.childNode(withName: "htHAGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAGStone(on root: SCNNode) {
        if root.childNode(withName: "htHAGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAGBase(on root: SCNNode) {
        if root.childNode(withName: "htHAGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

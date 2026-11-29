import SceneKit
import UIKit

/// Soft HT SoftTackShopBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBABlooms(on: root)
        addHBAStems(on: root)
        addHBALeaves(on: root)
        addHBABees(on: root)
        addHBADew(on: root)
        addHBAGrass(on: root)
        addHBAButterfly(on: root)
        addHBAStone(on: root)
        addHBASoil(on: root)
        addHBACloth(on: root)
        addHBABase(on: root)
        addHBAShadow(on: root)
        polishSoftTackShopBrushMossCrestMaterials(on: root)
    }

    private static func addHBABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBAStems(on root: SCNNode) {
        if root.childNode(withName: "htHBAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBABees(on root: SCNNode) {
        if root.childNode(withName: "htHBABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBADew(on root: SCNNode) {
        if root.childNode(withName: "htHBADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBAStone(on root: SCNNode) {
        if root.childNode(withName: "htHBAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBASoil(on root: SCNNode) {
        if root.childNode(withName: "htHBASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBACloth(on root: SCNNode) {
        if root.childNode(withName: "htHBACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBABase(on root: SCNNode) {
        if root.childNode(withName: "htHBABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTackShopBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

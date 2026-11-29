import SceneKit
import UIKit

/// Soft HT SoftEmblemClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTXBlooms(on: root)
        addJTXStems(on: root)
        addJTXLeaves(on: root)
        addJTXBees(on: root)
        addJTXDew(on: root)
        addJTXGrass(on: root)
        addJTXButterfly(on: root)
        addJTXStone(on: root)
        addJTXSoil(on: root)
        addJTXCloth(on: root)
        addJTXBase(on: root)
        addJTXShadow(on: root)
        polishSoftEmblemClothMossCrestMaterials(on: root)
    }

    private static func addJTXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTXStems(on root: SCNNode) {
        if root.childNode(withName: "htJTXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTXBees(on root: SCNNode) {
        if root.childNode(withName: "htJTXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTXDew(on root: SCNNode) {
        if root.childNode(withName: "htJTXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTXStone(on root: SCNNode) {
        if root.childNode(withName: "htJTXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTXBase(on root: SCNNode) {
        if root.childNode(withName: "htJTXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

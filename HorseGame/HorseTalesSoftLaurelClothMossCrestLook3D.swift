import SceneKit
import UIKit

/// Soft HT SoftLaurelClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDXBlooms(on: root)
        addJDXStems(on: root)
        addJDXLeaves(on: root)
        addJDXBees(on: root)
        addJDXDew(on: root)
        addJDXGrass(on: root)
        addJDXButterfly(on: root)
        addJDXStone(on: root)
        addJDXSoil(on: root)
        addJDXCloth(on: root)
        addJDXBase(on: root)
        addJDXShadow(on: root)
        polishSoftLaurelClothMossCrestMaterials(on: root)
    }

    private static func addJDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDXStems(on root: SCNNode) {
        if root.childNode(withName: "htJDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDXBees(on root: SCNNode) {
        if root.childNode(withName: "htJDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDXDew(on root: SCNNode) {
        if root.childNode(withName: "htJDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDXStone(on root: SCNNode) {
        if root.childNode(withName: "htJDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDXBase(on root: SCNNode) {
        if root.childNode(withName: "htJDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

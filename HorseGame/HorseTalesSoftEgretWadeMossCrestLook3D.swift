import SceneKit
import UIKit

/// Soft HT SoftEgretWadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEgretWadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDauBlooms(on: root)
        addDauStems(on: root)
        addDauLeaves(on: root)
        addDauBees(on: root)
        addDauDew(on: root)
        addDauGrass(on: root)
        addDauButterfly(on: root)
        addDauStone(on: root)
        addDauSoil(on: root)
        addDauCloth(on: root)
        addDauBase(on: root)
        addDauShadow(on: root)
        polishSoftEgretWadeMossCrestMaterials(on: root)
    }

    private static func addDauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEgretWadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDauStems(on root: SCNNode) {
        if root.childNode(withName: "htDauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEgretWadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEgretWadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDauBees(on root: SCNNode) {
        if root.childNode(withName: "htDauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEgretWadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDauDew(on root: SCNNode) {
        if root.childNode(withName: "htDauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEgretWadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDauGrass(on root: SCNNode) {
        if root.childNode(withName: "htDauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEgretWadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEgretWadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDauStone(on root: SCNNode) {
        if root.childNode(withName: "htDauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEgretWadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDauSoil(on root: SCNNode) {
        if root.childNode(withName: "htDauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgretWadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDauCloth(on root: SCNNode) {
        if root.childNode(withName: "htDauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgretWadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDauBase(on root: SCNNode) {
        if root.childNode(withName: "htDauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgretWadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDauShadow(on root: SCNNode) {
        if root.childNode(withName: "htDauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDauShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgretWadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEgretWadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

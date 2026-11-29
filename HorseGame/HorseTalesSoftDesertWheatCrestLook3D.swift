import SceneKit
import UIKit

/// Soft HT SoftDesertWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDesertWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDwwBlooms(on: root)
        addDwwStems(on: root)
        addDwwLeaves(on: root)
        addDwwBees(on: root)
        addDwwDew(on: root)
        addDwwGrass(on: root)
        addDwwButterfly(on: root)
        addDwwStone(on: root)
        addDwwSoil(on: root)
        addDwwCloth(on: root)
        addDwwBase(on: root)
        addDwwShadow(on: root)
        polishSoftDesertWheatCrestMaterials(on: root)
    }

    private static func addDwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDesertWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwwStems(on root: SCNNode) {
        if root.childNode(withName: "htDwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDesertWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDesertWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDwwBees(on root: SCNNode) {
        if root.childNode(withName: "htDwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDesertWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwwDew(on root: SCNNode) {
        if root.childNode(withName: "htDwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDesertWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDesertWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDesertWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwwStone(on root: SCNNode) {
        if root.childNode(withName: "htDwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDesertWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDesertWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDesertWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDwwBase(on root: SCNNode) {
        if root.childNode(withName: "htDwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDesertWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDesertWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDesertWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

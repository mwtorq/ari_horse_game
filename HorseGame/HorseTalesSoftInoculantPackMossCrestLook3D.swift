import SceneKit
import UIKit

/// Soft HT SoftInoculantPackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInoculantPackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQYBlooms(on: root)
        addDQYStems(on: root)
        addDQYLeaves(on: root)
        addDQYBees(on: root)
        addDQYDew(on: root)
        addDQYGrass(on: root)
        addDQYButterfly(on: root)
        addDQYStone(on: root)
        addDQYSoil(on: root)
        addDQYCloth(on: root)
        addDQYBase(on: root)
        addDQYShadow(on: root)
        polishSoftInoculantPackMossCrestMaterials(on: root)
    }

    private static func addDQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softInoculantPackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQYStems(on root: SCNNode) {
        if root.childNode(withName: "htDQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softInoculantPackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softInoculantPackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQYBees(on root: SCNNode) {
        if root.childNode(withName: "htDQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softInoculantPackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQYDew(on root: SCNNode) {
        if root.childNode(withName: "htDQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softInoculantPackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softInoculantPackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softInoculantPackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQYStone(on root: SCNNode) {
        if root.childNode(withName: "htDQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softInoculantPackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInoculantPackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInoculantPackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQYBase(on root: SCNNode) {
        if root.childNode(withName: "htDQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInoculantPackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInoculantPackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInoculantPackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

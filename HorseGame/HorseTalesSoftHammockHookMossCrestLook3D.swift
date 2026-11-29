import SceneKit
import UIKit

/// Soft HT SoftHammockHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHammockHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTQBlooms(on: root)
        addDTQStems(on: root)
        addDTQLeaves(on: root)
        addDTQBees(on: root)
        addDTQDew(on: root)
        addDTQGrass(on: root)
        addDTQButterfly(on: root)
        addDTQStone(on: root)
        addDTQSoil(on: root)
        addDTQCloth(on: root)
        addDTQBase(on: root)
        addDTQShadow(on: root)
        polishSoftHammockHookMossCrestMaterials(on: root)
    }

    private static func addDTQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHammockHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTQStems(on root: SCNNode) {
        if root.childNode(withName: "htDTQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHammockHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHammockHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTQBees(on root: SCNNode) {
        if root.childNode(withName: "htDTQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHammockHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTQDew(on root: SCNNode) {
        if root.childNode(withName: "htDTQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHammockHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHammockHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHammockHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTQStone(on root: SCNNode) {
        if root.childNode(withName: "htDTQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHammockHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHammockHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHammockHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTQBase(on root: SCNNode) {
        if root.childNode(withName: "htDTQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHammockHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHammockHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHammockHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

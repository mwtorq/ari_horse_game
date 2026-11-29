import SceneKit
import UIKit

/// Soft HT SoftEnginePaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnginePaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQQBlooms(on: root)
        addEQQStems(on: root)
        addEQQLeaves(on: root)
        addEQQBees(on: root)
        addEQQDew(on: root)
        addEQQGrass(on: root)
        addEQQButterfly(on: root)
        addEQQStone(on: root)
        addEQQSoil(on: root)
        addEQQCloth(on: root)
        addEQQBase(on: root)
        addEQQShadow(on: root)
        polishSoftEnginePaintMossCrestMaterials(on: root)
    }

    private static func addEQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnginePaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQQStems(on root: SCNNode) {
        if root.childNode(withName: "htEQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnginePaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnginePaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQQBees(on root: SCNNode) {
        if root.childNode(withName: "htEQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnginePaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQQDew(on root: SCNNode) {
        if root.childNode(withName: "htEQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnginePaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnginePaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnginePaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQQStone(on root: SCNNode) {
        if root.childNode(withName: "htEQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnginePaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnginePaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnginePaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQQBase(on root: SCNNode) {
        if root.childNode(withName: "htEQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnginePaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnginePaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnginePaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

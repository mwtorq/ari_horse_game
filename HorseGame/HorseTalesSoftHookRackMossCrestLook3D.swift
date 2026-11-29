import SceneKit
import UIKit

/// Soft HT SoftHookRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHookRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYNBlooms(on: root)
        addCYNStems(on: root)
        addCYNLeaves(on: root)
        addCYNBees(on: root)
        addCYNDew(on: root)
        addCYNGrass(on: root)
        addCYNButterfly(on: root)
        addCYNStone(on: root)
        addCYNSoil(on: root)
        addCYNCloth(on: root)
        addCYNBase(on: root)
        addCYNShadow(on: root)
        polishSoftHookRackMossCrestMaterials(on: root)
    }

    private static func addCYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHookRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYNStems(on root: SCNNode) {
        if root.childNode(withName: "htCYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHookRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHookRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYNBees(on root: SCNNode) {
        if root.childNode(withName: "htCYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHookRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYNDew(on root: SCNNode) {
        if root.childNode(withName: "htCYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHookRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHookRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHookRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYNStone(on root: SCNNode) {
        if root.childNode(withName: "htCYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHookRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHookRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHookRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYNBase(on root: SCNNode) {
        if root.childNode(withName: "htCYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHookRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHookRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHookRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

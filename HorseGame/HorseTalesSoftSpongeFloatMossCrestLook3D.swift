import SceneKit
import UIKit

/// Soft HT SoftSpongeFloatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpongeFloatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGNBlooms(on: root)
        addDGNStems(on: root)
        addDGNLeaves(on: root)
        addDGNBees(on: root)
        addDGNDew(on: root)
        addDGNGrass(on: root)
        addDGNButterfly(on: root)
        addDGNStone(on: root)
        addDGNSoil(on: root)
        addDGNCloth(on: root)
        addDGNBase(on: root)
        addDGNShadow(on: root)
        polishSoftSpongeFloatMossCrestMaterials(on: root)
    }

    private static func addDGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpongeFloatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGNStems(on root: SCNNode) {
        if root.childNode(withName: "htDGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpongeFloatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpongeFloatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGNBees(on root: SCNNode) {
        if root.childNode(withName: "htDGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpongeFloatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGNDew(on root: SCNNode) {
        if root.childNode(withName: "htDGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpongeFloatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpongeFloatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpongeFloatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGNStone(on root: SCNNode) {
        if root.childNode(withName: "htDGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpongeFloatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpongeFloatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpongeFloatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGNBase(on root: SCNNode) {
        if root.childNode(withName: "htDGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpongeFloatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpongeFloatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpongeFloatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

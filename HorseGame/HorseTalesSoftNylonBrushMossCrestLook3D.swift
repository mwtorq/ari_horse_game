import SceneKit
import UIKit

/// Soft HT SoftNylonBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNylonBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJPBlooms(on: root)
        addDJPStems(on: root)
        addDJPLeaves(on: root)
        addDJPBees(on: root)
        addDJPDew(on: root)
        addDJPGrass(on: root)
        addDJPButterfly(on: root)
        addDJPStone(on: root)
        addDJPSoil(on: root)
        addDJPCloth(on: root)
        addDJPBase(on: root)
        addDJPShadow(on: root)
        polishSoftNylonBrushMossCrestMaterials(on: root)
    }

    private static func addDJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNylonBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJPStems(on root: SCNNode) {
        if root.childNode(withName: "htDJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNylonBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNylonBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJPBees(on root: SCNNode) {
        if root.childNode(withName: "htDJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNylonBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJPDew(on root: SCNNode) {
        if root.childNode(withName: "htDJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNylonBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNylonBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNylonBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJPStone(on root: SCNNode) {
        if root.childNode(withName: "htDJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNylonBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNylonBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNylonBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJPBase(on root: SCNNode) {
        if root.childNode(withName: "htDJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNylonBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNylonBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNylonBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

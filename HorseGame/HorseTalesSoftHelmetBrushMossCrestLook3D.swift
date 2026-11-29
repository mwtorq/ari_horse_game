import SceneKit
import UIKit

/// Soft HT SoftHelmetBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICWBlooms(on: root)
        addICWStems(on: root)
        addICWLeaves(on: root)
        addICWBees(on: root)
        addICWDew(on: root)
        addICWGrass(on: root)
        addICWButterfly(on: root)
        addICWStone(on: root)
        addICWSoil(on: root)
        addICWCloth(on: root)
        addICWBase(on: root)
        addICWShadow(on: root)
        polishSoftHelmetBrushMossCrestMaterials(on: root)
    }

    private static func addICWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICWStems(on root: SCNNode) {
        if root.childNode(withName: "htICWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICWBees(on root: SCNNode) {
        if root.childNode(withName: "htICWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICWDew(on root: SCNNode) {
        if root.childNode(withName: "htICWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICWGrass(on root: SCNNode) {
        if root.childNode(withName: "htICWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICWStone(on root: SCNNode) {
        if root.childNode(withName: "htICWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICWSoil(on root: SCNNode) {
        if root.childNode(withName: "htICWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICWCloth(on root: SCNNode) {
        if root.childNode(withName: "htICWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICWBase(on root: SCNNode) {
        if root.childNode(withName: "htICWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICWShadow(on root: SCNNode) {
        if root.childNode(withName: "htICWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

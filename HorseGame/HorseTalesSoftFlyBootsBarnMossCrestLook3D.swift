import SceneKit
import UIKit

/// Soft HT SoftFlyBootsBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlyBootsBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGOBlooms(on: root)
        addFGOStems(on: root)
        addFGOLeaves(on: root)
        addFGOBees(on: root)
        addFGODew(on: root)
        addFGOGrass(on: root)
        addFGOButterfly(on: root)
        addFGOStone(on: root)
        addFGOSoil(on: root)
        addFGOCloth(on: root)
        addFGOBase(on: root)
        addFGOShadow(on: root)
        polishSoftFlyBootsBarnMossCrestMaterials(on: root)
    }

    private static func addFGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlyBootsBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGOStems(on root: SCNNode) {
        if root.childNode(withName: "htFGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlyBootsBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlyBootsBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGOBees(on root: SCNNode) {
        if root.childNode(withName: "htFGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlyBootsBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGODew(on root: SCNNode) {
        if root.childNode(withName: "htFGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlyBootsBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlyBootsBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlyBootsBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGOStone(on root: SCNNode) {
        if root.childNode(withName: "htFGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlyBootsBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyBootsBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyBootsBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGOBase(on root: SCNNode) {
        if root.childNode(withName: "htFGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyBootsBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFlyBootsBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlyBootsBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

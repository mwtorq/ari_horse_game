import SceneKit
import UIKit

/// Soft HT SoftFarrierQuenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierQuenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMWBlooms(on: root)
        addHMWStems(on: root)
        addHMWLeaves(on: root)
        addHMWBees(on: root)
        addHMWDew(on: root)
        addHMWGrass(on: root)
        addHMWButterfly(on: root)
        addHMWStone(on: root)
        addHMWSoil(on: root)
        addHMWCloth(on: root)
        addHMWBase(on: root)
        addHMWShadow(on: root)
        polishSoftFarrierQuenchMossCrestMaterials(on: root)
    }

    private static func addHMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierQuenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMWStems(on root: SCNNode) {
        if root.childNode(withName: "htHMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierQuenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierQuenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMWBees(on root: SCNNode) {
        if root.childNode(withName: "htHMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierQuenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMWDew(on root: SCNNode) {
        if root.childNode(withName: "htHMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierQuenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierQuenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierQuenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMWStone(on root: SCNNode) {
        if root.childNode(withName: "htHMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierQuenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierQuenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierQuenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMWBase(on root: SCNNode) {
        if root.childNode(withName: "htHMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierQuenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFarrierQuenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierQuenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

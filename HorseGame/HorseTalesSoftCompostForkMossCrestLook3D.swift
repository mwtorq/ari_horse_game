import SceneKit
import UIKit

/// Soft HT SoftCompostForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompostForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLWBlooms(on: root)
        addDLWStems(on: root)
        addDLWLeaves(on: root)
        addDLWBees(on: root)
        addDLWDew(on: root)
        addDLWGrass(on: root)
        addDLWButterfly(on: root)
        addDLWStone(on: root)
        addDLWSoil(on: root)
        addDLWCloth(on: root)
        addDLWBase(on: root)
        addDLWShadow(on: root)
        polishSoftCompostForkMossCrestMaterials(on: root)
    }

    private static func addDLWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompostForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLWStems(on root: SCNNode) {
        if root.childNode(withName: "htDLWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompostForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompostForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLWBees(on root: SCNNode) {
        if root.childNode(withName: "htDLWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompostForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLWDew(on root: SCNNode) {
        if root.childNode(withName: "htDLWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompostForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompostForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompostForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLWStone(on root: SCNNode) {
        if root.childNode(withName: "htDLWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompostForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompostForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompostForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLWBase(on root: SCNNode) {
        if root.childNode(withName: "htDLWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompostForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompostForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompostForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

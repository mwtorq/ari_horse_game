import SceneKit
import UIKit

/// Soft HT SoftTimerClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimerClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIWBlooms(on: root)
        addGIWStems(on: root)
        addGIWLeaves(on: root)
        addGIWBees(on: root)
        addGIWDew(on: root)
        addGIWGrass(on: root)
        addGIWButterfly(on: root)
        addGIWStone(on: root)
        addGIWSoil(on: root)
        addGIWCloth(on: root)
        addGIWBase(on: root)
        addGIWShadow(on: root)
        polishSoftTimerClockBarnMossCrestMaterials(on: root)
    }

    private static func addGIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimerClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIWStems(on root: SCNNode) {
        if root.childNode(withName: "htGIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimerClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimerClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIWBees(on root: SCNNode) {
        if root.childNode(withName: "htGIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimerClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIWDew(on root: SCNNode) {
        if root.childNode(withName: "htGIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimerClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimerClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimerClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIWStone(on root: SCNNode) {
        if root.childNode(withName: "htGIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimerClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimerClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimerClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIWBase(on root: SCNNode) {
        if root.childNode(withName: "htGIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimerClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimerClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimerClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

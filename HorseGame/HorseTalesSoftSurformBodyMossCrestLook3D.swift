import SceneKit
import UIKit

/// Soft HT SoftSurformBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurformBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETWBlooms(on: root)
        addETWStems(on: root)
        addETWLeaves(on: root)
        addETWBees(on: root)
        addETWDew(on: root)
        addETWGrass(on: root)
        addETWButterfly(on: root)
        addETWStone(on: root)
        addETWSoil(on: root)
        addETWCloth(on: root)
        addETWBase(on: root)
        addETWShadow(on: root)
        polishSoftSurformBodyMossCrestMaterials(on: root)
    }

    private static func addETWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurformBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETWStems(on root: SCNNode) {
        if root.childNode(withName: "htETWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurformBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurformBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETWBees(on root: SCNNode) {
        if root.childNode(withName: "htETWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurformBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETWDew(on root: SCNNode) {
        if root.childNode(withName: "htETWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurformBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETWGrass(on root: SCNNode) {
        if root.childNode(withName: "htETWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurformBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurformBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETWStone(on root: SCNNode) {
        if root.childNode(withName: "htETWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurformBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETWSoil(on root: SCNNode) {
        if root.childNode(withName: "htETWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurformBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETWCloth(on root: SCNNode) {
        if root.childNode(withName: "htETWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurformBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETWBase(on root: SCNNode) {
        if root.childNode(withName: "htETWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurformBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETWShadow(on root: SCNNode) {
        if root.childNode(withName: "htETWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSurformBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurformBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

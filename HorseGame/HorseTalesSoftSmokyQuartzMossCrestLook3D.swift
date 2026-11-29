import SceneKit
import UIKit

/// Soft HT SoftSmokyQuartzMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmokyQuartzMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZbqBlooms(on: root)
        addZbqStems(on: root)
        addZbqLeaves(on: root)
        addZbqBees(on: root)
        addZbqDew(on: root)
        addZbqGrass(on: root)
        addZbqButterfly(on: root)
        addZbqStone(on: root)
        addZbqSoil(on: root)
        addZbqCloth(on: root)
        addZbqBase(on: root)
        addZbqShadow(on: root)
        polishSoftSmokyQuartzMossCrestMaterials(on: root)
    }

    private static func addZbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmokyQuartzMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbqStems(on root: SCNNode) {
        if root.childNode(withName: "htZbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmokyQuartzMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmokyQuartzMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZbqBees(on root: SCNNode) {
        if root.childNode(withName: "htZbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmokyQuartzMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbqDew(on root: SCNNode) {
        if root.childNode(withName: "htZbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmokyQuartzMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htZbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmokyQuartzMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmokyQuartzMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbqStone(on root: SCNNode) {
        if root.childNode(withName: "htZbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmokyQuartzMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htZbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmokyQuartzMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htZbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmokyQuartzMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbqBase(on root: SCNNode) {
        if root.childNode(withName: "htZbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmokyQuartzMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htZbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmokyQuartzMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmokyQuartzMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftMilkyQuartzMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilkyQuartzMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAbqBlooms(on: root)
        addAbqStems(on: root)
        addAbqLeaves(on: root)
        addAbqBees(on: root)
        addAbqDew(on: root)
        addAbqGrass(on: root)
        addAbqButterfly(on: root)
        addAbqStone(on: root)
        addAbqSoil(on: root)
        addAbqCloth(on: root)
        addAbqBase(on: root)
        addAbqShadow(on: root)
        polishSoftMilkyQuartzMossCrestMaterials(on: root)
    }

    private static func addAbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilkyQuartzMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbqStems(on root: SCNNode) {
        if root.childNode(withName: "htAbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilkyQuartzMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilkyQuartzMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAbqBees(on root: SCNNode) {
        if root.childNode(withName: "htAbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilkyQuartzMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbqDew(on root: SCNNode) {
        if root.childNode(withName: "htAbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilkyQuartzMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htAbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilkyQuartzMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilkyQuartzMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbqStone(on root: SCNNode) {
        if root.childNode(withName: "htAbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilkyQuartzMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htAbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkyQuartzMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htAbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkyQuartzMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbqBase(on root: SCNNode) {
        if root.childNode(withName: "htAbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkyQuartzMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htAbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMilkyQuartzMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilkyQuartzMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

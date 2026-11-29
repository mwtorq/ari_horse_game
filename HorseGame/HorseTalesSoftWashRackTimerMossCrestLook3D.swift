import SceneKit
import UIKit

/// Soft HT SoftWashRackTimerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackTimerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGEBlooms(on: root)
        addHGEStems(on: root)
        addHGELeaves(on: root)
        addHGEBees(on: root)
        addHGEDew(on: root)
        addHGEGrass(on: root)
        addHGEButterfly(on: root)
        addHGEStone(on: root)
        addHGESoil(on: root)
        addHGECloth(on: root)
        addHGEBase(on: root)
        addHGEShadow(on: root)
        polishSoftWashRackTimerMossCrestMaterials(on: root)
    }

    private static func addHGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackTimerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGEStems(on root: SCNNode) {
        if root.childNode(withName: "htHGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackTimerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackTimerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGEBees(on root: SCNNode) {
        if root.childNode(withName: "htHGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackTimerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGEDew(on root: SCNNode) {
        if root.childNode(withName: "htHGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackTimerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackTimerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackTimerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGEStone(on root: SCNNode) {
        if root.childNode(withName: "htHGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackTimerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGESoil(on root: SCNNode) {
        if root.childNode(withName: "htHGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackTimerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGECloth(on root: SCNNode) {
        if root.childNode(withName: "htHGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackTimerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGEBase(on root: SCNNode) {
        if root.childNode(withName: "htHGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackTimerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackTimerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackTimerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftCrowNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrowNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPtqBlooms(on: root)
        addPtqStems(on: root)
        addPtqLeaves(on: root)
        addPtqBees(on: root)
        addPtqDew(on: root)
        addPtqGrass(on: root)
        addPtqButterfly(on: root)
        addPtqStone(on: root)
        addPtqSoil(on: root)
        addPtqCloth(on: root)
        addPtqBase(on: root)
        addPtqShadow(on: root)
        polishSoftCrowNestMossCrestMaterials(on: root)
    }

    private static func addPtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrowNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtqStems(on root: SCNNode) {
        if root.childNode(withName: "htPtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrowNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrowNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPtqBees(on root: SCNNode) {
        if root.childNode(withName: "htPtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrowNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtqDew(on root: SCNNode) {
        if root.childNode(withName: "htPtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrowNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htPtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrowNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrowNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtqStone(on root: SCNNode) {
        if root.childNode(withName: "htPtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrowNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htPtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrowNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htPtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrowNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtqBase(on root: SCNNode) {
        if root.childNode(withName: "htPtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrowNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htPtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrowNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrowNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

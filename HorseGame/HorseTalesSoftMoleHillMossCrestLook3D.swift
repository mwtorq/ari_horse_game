import SceneKit
import UIKit

/// Soft HT SoftMoleHillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoleHillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDfqBlooms(on: root)
        addDfqStems(on: root)
        addDfqLeaves(on: root)
        addDfqBees(on: root)
        addDfqDew(on: root)
        addDfqGrass(on: root)
        addDfqButterfly(on: root)
        addDfqStone(on: root)
        addDfqSoil(on: root)
        addDfqCloth(on: root)
        addDfqBase(on: root)
        addDfqShadow(on: root)
        polishSoftMoleHillMossCrestMaterials(on: root)
    }

    private static func addDfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoleHillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfqStems(on root: SCNNode) {
        if root.childNode(withName: "htDfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoleHillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoleHillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDfqBees(on root: SCNNode) {
        if root.childNode(withName: "htDfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoleHillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfqDew(on root: SCNNode) {
        if root.childNode(withName: "htDfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoleHillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htDfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoleHillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoleHillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDfqStone(on root: SCNNode) {
        if root.childNode(withName: "htDfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoleHillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htDfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoleHillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htDfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoleHillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDfqBase(on root: SCNNode) {
        if root.childNode(withName: "htDfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoleHillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htDfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDfqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoleHillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoleHillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

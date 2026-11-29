import SceneKit
import UIKit

/// Soft HT SoftSinkCaddyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSinkCaddyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYMBlooms(on: root)
        addDYMStems(on: root)
        addDYMLeaves(on: root)
        addDYMBees(on: root)
        addDYMDew(on: root)
        addDYMGrass(on: root)
        addDYMButterfly(on: root)
        addDYMStone(on: root)
        addDYMSoil(on: root)
        addDYMCloth(on: root)
        addDYMBase(on: root)
        addDYMShadow(on: root)
        polishSoftSinkCaddyMossCrestMaterials(on: root)
    }

    private static func addDYMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSinkCaddyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYMStems(on root: SCNNode) {
        if root.childNode(withName: "htDYMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSinkCaddyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSinkCaddyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYMBees(on root: SCNNode) {
        if root.childNode(withName: "htDYMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSinkCaddyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYMDew(on root: SCNNode) {
        if root.childNode(withName: "htDYMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSinkCaddyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSinkCaddyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSinkCaddyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYMStone(on root: SCNNode) {
        if root.childNode(withName: "htDYMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSinkCaddyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSinkCaddyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSinkCaddyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYMBase(on root: SCNNode) {
        if root.childNode(withName: "htDYMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSinkCaddyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSinkCaddyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSinkCaddyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

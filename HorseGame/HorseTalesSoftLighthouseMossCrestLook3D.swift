import SceneKit
import UIKit

/// Soft HT SoftLighthouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLighthouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCtqBlooms(on: root)
        addCtqStems(on: root)
        addCtqLeaves(on: root)
        addCtqBees(on: root)
        addCtqDew(on: root)
        addCtqGrass(on: root)
        addCtqButterfly(on: root)
        addCtqStone(on: root)
        addCtqSoil(on: root)
        addCtqCloth(on: root)
        addCtqBase(on: root)
        addCtqShadow(on: root)
        polishSoftLighthouseMossCrestMaterials(on: root)
    }

    private static func addCtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLighthouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtqStems(on root: SCNNode) {
        if root.childNode(withName: "htCtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLighthouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLighthouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtqBees(on root: SCNNode) {
        if root.childNode(withName: "htCtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLighthouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtqDew(on root: SCNNode) {
        if root.childNode(withName: "htCtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLighthouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLighthouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLighthouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtqStone(on root: SCNNode) {
        if root.childNode(withName: "htCtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLighthouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLighthouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLighthouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtqBase(on root: SCNNode) {
        if root.childNode(withName: "htCtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLighthouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLighthouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLighthouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

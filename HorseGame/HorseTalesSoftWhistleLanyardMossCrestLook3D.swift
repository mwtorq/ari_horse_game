import SceneKit
import UIKit

/// Soft HT SoftWhistleLanyardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhistleLanyardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTCBlooms(on: root)
        addDTCStems(on: root)
        addDTCLeaves(on: root)
        addDTCBees(on: root)
        addDTCDew(on: root)
        addDTCGrass(on: root)
        addDTCButterfly(on: root)
        addDTCStone(on: root)
        addDTCSoil(on: root)
        addDTCCloth(on: root)
        addDTCBase(on: root)
        addDTCShadow(on: root)
        polishSoftWhistleLanyardMossCrestMaterials(on: root)
    }

    private static func addDTCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhistleLanyardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTCStems(on root: SCNNode) {
        if root.childNode(withName: "htDTCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhistleLanyardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhistleLanyardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTCBees(on root: SCNNode) {
        if root.childNode(withName: "htDTCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhistleLanyardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTCDew(on root: SCNNode) {
        if root.childNode(withName: "htDTCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhistleLanyardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhistleLanyardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhistleLanyardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTCStone(on root: SCNNode) {
        if root.childNode(withName: "htDTCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhistleLanyardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhistleLanyardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhistleLanyardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTCBase(on root: SCNNode) {
        if root.childNode(withName: "htDTCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhistleLanyardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhistleLanyardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhistleLanyardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

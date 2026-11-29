import SceneKit
import UIKit

/// Soft HT SoftMixingStickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMixingStickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIDBlooms(on: root)
        addDIDStems(on: root)
        addDIDLeaves(on: root)
        addDIDBees(on: root)
        addDIDDew(on: root)
        addDIDGrass(on: root)
        addDIDButterfly(on: root)
        addDIDStone(on: root)
        addDIDSoil(on: root)
        addDIDCloth(on: root)
        addDIDBase(on: root)
        addDIDShadow(on: root)
        polishSoftMixingStickMossCrestMaterials(on: root)
    }

    private static func addDIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMixingStickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIDStems(on root: SCNNode) {
        if root.childNode(withName: "htDIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMixingStickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMixingStickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIDBees(on root: SCNNode) {
        if root.childNode(withName: "htDIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMixingStickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIDDew(on root: SCNNode) {
        if root.childNode(withName: "htDIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMixingStickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMixingStickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMixingStickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIDStone(on root: SCNNode) {
        if root.childNode(withName: "htDIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMixingStickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMixingStickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMixingStickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIDBase(on root: SCNNode) {
        if root.childNode(withName: "htDIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMixingStickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIDShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMixingStickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMixingStickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

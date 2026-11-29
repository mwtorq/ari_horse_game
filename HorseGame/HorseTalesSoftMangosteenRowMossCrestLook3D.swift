import SceneKit
import UIKit

/// Soft HT SoftMangosteenRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMangosteenRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMXBlooms(on: root)
        addAMXStems(on: root)
        addAMXLeaves(on: root)
        addAMXBees(on: root)
        addAMXDew(on: root)
        addAMXGrass(on: root)
        addAMXButterfly(on: root)
        addAMXStone(on: root)
        addAMXSoil(on: root)
        addAMXCloth(on: root)
        addAMXBase(on: root)
        addAMXShadow(on: root)
        polishSoftMangosteenRowMossCrestMaterials(on: root)
    }

    private static func addAMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMangosteenRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMXStems(on root: SCNNode) {
        if root.childNode(withName: "htAMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMangosteenRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMangosteenRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMXBees(on root: SCNNode) {
        if root.childNode(withName: "htAMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMangosteenRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMXDew(on root: SCNNode) {
        if root.childNode(withName: "htAMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMangosteenRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMangosteenRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMangosteenRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMXStone(on root: SCNNode) {
        if root.childNode(withName: "htAMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMangosteenRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMangosteenRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMangosteenRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMXBase(on root: SCNNode) {
        if root.childNode(withName: "htAMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMangosteenRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMangosteenRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMangosteenRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

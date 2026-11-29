import SceneKit
import UIKit

/// Soft HT SoftFenceBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLCBlooms(on: root)
        addDLCStems(on: root)
        addDLCLeaves(on: root)
        addDLCBees(on: root)
        addDLCDew(on: root)
        addDLCGrass(on: root)
        addDLCButterfly(on: root)
        addDLCStone(on: root)
        addDLCSoil(on: root)
        addDLCCloth(on: root)
        addDLCBase(on: root)
        addDLCShadow(on: root)
        polishSoftFenceBarMossCrestMaterials(on: root)
    }

    private static func addDLCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLCStems(on root: SCNNode) {
        if root.childNode(withName: "htDLCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLCBees(on root: SCNNode) {
        if root.childNode(withName: "htDLCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLCDew(on root: SCNNode) {
        if root.childNode(withName: "htDLCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLCStone(on root: SCNNode) {
        if root.childNode(withName: "htDLCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLCBase(on root: SCNNode) {
        if root.childNode(withName: "htDLCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftTrophyBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPCBlooms(on: root)
        addIPCStems(on: root)
        addIPCLeaves(on: root)
        addIPCBees(on: root)
        addIPCDew(on: root)
        addIPCGrass(on: root)
        addIPCButterfly(on: root)
        addIPCStone(on: root)
        addIPCSoil(on: root)
        addIPCCloth(on: root)
        addIPCBase(on: root)
        addIPCShadow(on: root)
        polishSoftTrophyBrushMossCrestMaterials(on: root)
    }

    private static func addIPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPCStems(on root: SCNNode) {
        if root.childNode(withName: "htIPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPCBees(on root: SCNNode) {
        if root.childNode(withName: "htIPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPCDew(on root: SCNNode) {
        if root.childNode(withName: "htIPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPCStone(on root: SCNNode) {
        if root.childNode(withName: "htIPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPCBase(on root: SCNNode) {
        if root.childNode(withName: "htIPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrophyBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

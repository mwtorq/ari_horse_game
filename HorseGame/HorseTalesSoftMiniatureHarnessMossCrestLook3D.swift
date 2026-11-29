import SceneKit
import UIKit

/// Soft HT SoftMiniatureHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMiniatureHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZCBlooms(on: root)
        addBZCStems(on: root)
        addBZCLeaves(on: root)
        addBZCBees(on: root)
        addBZCDew(on: root)
        addBZCGrass(on: root)
        addBZCButterfly(on: root)
        addBZCStone(on: root)
        addBZCSoil(on: root)
        addBZCCloth(on: root)
        addBZCBase(on: root)
        addBZCShadow(on: root)
        polishSoftMiniatureHarnessMossCrestMaterials(on: root)
    }

    private static func addBZCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMiniatureHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZCStems(on root: SCNNode) {
        if root.childNode(withName: "htBZCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMiniatureHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMiniatureHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZCBees(on root: SCNNode) {
        if root.childNode(withName: "htBZCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMiniatureHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZCDew(on root: SCNNode) {
        if root.childNode(withName: "htBZCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMiniatureHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMiniatureHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMiniatureHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZCStone(on root: SCNNode) {
        if root.childNode(withName: "htBZCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMiniatureHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMiniatureHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMiniatureHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZCBase(on root: SCNNode) {
        if root.childNode(withName: "htBZCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMiniatureHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMiniatureHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMiniatureHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

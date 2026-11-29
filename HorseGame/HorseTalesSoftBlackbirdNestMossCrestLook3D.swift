import SceneKit
import UIKit

/// Soft HT SoftBlackbirdNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackbirdNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJCBlooms(on: root)
        addBJCStems(on: root)
        addBJCLeaves(on: root)
        addBJCBees(on: root)
        addBJCDew(on: root)
        addBJCGrass(on: root)
        addBJCButterfly(on: root)
        addBJCStone(on: root)
        addBJCSoil(on: root)
        addBJCCloth(on: root)
        addBJCBase(on: root)
        addBJCShadow(on: root)
        polishSoftBlackbirdNestMossCrestMaterials(on: root)
    }

    private static func addBJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackbirdNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJCStems(on root: SCNNode) {
        if root.childNode(withName: "htBJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackbirdNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackbirdNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJCBees(on root: SCNNode) {
        if root.childNode(withName: "htBJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackbirdNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJCDew(on root: SCNNode) {
        if root.childNode(withName: "htBJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackbirdNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackbirdNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackbirdNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJCStone(on root: SCNNode) {
        if root.childNode(withName: "htBJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackbirdNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlackbirdNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlackbirdNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJCBase(on root: SCNNode) {
        if root.childNode(withName: "htBJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlackbirdNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlackbirdNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackbirdNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

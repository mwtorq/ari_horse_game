import SceneKit
import UIKit

/// Soft HT SoftShotWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShotWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRkkBlooms(on: root)
        addRkkStems(on: root)
        addRkkLeaves(on: root)
        addRkkBees(on: root)
        addRkkDew(on: root)
        addRkkGrass(on: root)
        addRkkButterfly(on: root)
        addRkkStone(on: root)
        addRkkSoil(on: root)
        addRkkCloth(on: root)
        addRkkBase(on: root)
        addRkkShadow(on: root)
        polishSoftShotWheatCrestMaterials(on: root)
    }

    private static func addRkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShotWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkkStems(on root: SCNNode) {
        if root.childNode(withName: "htRkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShotWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShotWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRkkBees(on root: SCNNode) {
        if root.childNode(withName: "htRkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShotWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkkDew(on root: SCNNode) {
        if root.childNode(withName: "htRkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShotWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htRkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShotWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShotWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkkStone(on root: SCNNode) {
        if root.childNode(withName: "htRkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShotWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htRkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShotWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htRkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShotWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkkBase(on root: SCNNode) {
        if root.childNode(withName: "htRkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShotWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htRkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShotWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShotWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

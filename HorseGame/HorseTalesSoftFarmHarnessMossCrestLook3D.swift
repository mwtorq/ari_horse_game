import SceneKit
import UIKit

/// Soft HT SoftFarmHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarmHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYTBlooms(on: root)
        addBYTStems(on: root)
        addBYTLeaves(on: root)
        addBYTBees(on: root)
        addBYTDew(on: root)
        addBYTGrass(on: root)
        addBYTButterfly(on: root)
        addBYTStone(on: root)
        addBYTSoil(on: root)
        addBYTCloth(on: root)
        addBYTBase(on: root)
        addBYTShadow(on: root)
        polishSoftFarmHarnessMossCrestMaterials(on: root)
    }

    private static func addBYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarmHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYTStems(on root: SCNNode) {
        if root.childNode(withName: "htBYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarmHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarmHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYTBees(on root: SCNNode) {
        if root.childNode(withName: "htBYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarmHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYTDew(on root: SCNNode) {
        if root.childNode(withName: "htBYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarmHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarmHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarmHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYTStone(on root: SCNNode) {
        if root.childNode(withName: "htBYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarmHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarmHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarmHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYTBase(on root: SCNNode) {
        if root.childNode(withName: "htBYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarmHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFarmHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarmHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

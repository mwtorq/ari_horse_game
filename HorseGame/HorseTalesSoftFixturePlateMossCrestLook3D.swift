import SceneKit
import UIKit

/// Soft HT SoftFixturePlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFixturePlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJTBlooms(on: root)
        addEJTStems(on: root)
        addEJTLeaves(on: root)
        addEJTBees(on: root)
        addEJTDew(on: root)
        addEJTGrass(on: root)
        addEJTButterfly(on: root)
        addEJTStone(on: root)
        addEJTSoil(on: root)
        addEJTCloth(on: root)
        addEJTBase(on: root)
        addEJTShadow(on: root)
        polishSoftFixturePlateMossCrestMaterials(on: root)
    }

    private static func addEJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFixturePlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJTStems(on root: SCNNode) {
        if root.childNode(withName: "htEJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFixturePlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFixturePlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJTBees(on root: SCNNode) {
        if root.childNode(withName: "htEJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFixturePlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJTDew(on root: SCNNode) {
        if root.childNode(withName: "htEJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFixturePlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFixturePlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFixturePlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJTStone(on root: SCNNode) {
        if root.childNode(withName: "htEJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFixturePlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFixturePlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFixturePlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJTBase(on root: SCNNode) {
        if root.childNode(withName: "htEJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFixturePlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFixturePlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFixturePlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

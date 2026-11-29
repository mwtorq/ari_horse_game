import SceneKit
import UIKit

/// Soft HT SoftPullOffsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPullOffsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCTBlooms(on: root)
        addCCTStems(on: root)
        addCCTLeaves(on: root)
        addCCTBees(on: root)
        addCCTDew(on: root)
        addCCTGrass(on: root)
        addCCTButterfly(on: root)
        addCCTStone(on: root)
        addCCTSoil(on: root)
        addCCTCloth(on: root)
        addCCTBase(on: root)
        addCCTShadow(on: root)
        polishSoftPullOffsMossCrestMaterials(on: root)
    }

    private static func addCCTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPullOffsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCTStems(on root: SCNNode) {
        if root.childNode(withName: "htCCTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPullOffsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPullOffsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCTBees(on root: SCNNode) {
        if root.childNode(withName: "htCCTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPullOffsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCTDew(on root: SCNNode) {
        if root.childNode(withName: "htCCTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPullOffsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPullOffsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPullOffsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCTStone(on root: SCNNode) {
        if root.childNode(withName: "htCCTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPullOffsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPullOffsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPullOffsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCTBase(on root: SCNNode) {
        if root.childNode(withName: "htCCTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPullOffsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCTShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPullOffsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPullOffsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

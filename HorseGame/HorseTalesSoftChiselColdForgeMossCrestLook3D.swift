import SceneKit
import UIKit

/// Soft HT SoftChiselColdForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiselColdForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYTBlooms(on: root)
        addEYTStems(on: root)
        addEYTLeaves(on: root)
        addEYTBees(on: root)
        addEYTDew(on: root)
        addEYTGrass(on: root)
        addEYTButterfly(on: root)
        addEYTStone(on: root)
        addEYTSoil(on: root)
        addEYTCloth(on: root)
        addEYTBase(on: root)
        addEYTShadow(on: root)
        polishSoftChiselColdForgeMossCrestMaterials(on: root)
    }

    private static func addEYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiselColdForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYTStems(on root: SCNNode) {
        if root.childNode(withName: "htEYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiselColdForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiselColdForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYTBees(on root: SCNNode) {
        if root.childNode(withName: "htEYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiselColdForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYTDew(on root: SCNNode) {
        if root.childNode(withName: "htEYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiselColdForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiselColdForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiselColdForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYTStone(on root: SCNNode) {
        if root.childNode(withName: "htEYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiselColdForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChiselColdForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChiselColdForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYTBase(on root: SCNNode) {
        if root.childNode(withName: "htEYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChiselColdForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChiselColdForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiselColdForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

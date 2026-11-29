import SceneKit
import UIKit

/// Soft HT SoftHuckleberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHuckleberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKTBlooms(on: root)
        addAKTStems(on: root)
        addAKTLeaves(on: root)
        addAKTBees(on: root)
        addAKTDew(on: root)
        addAKTGrass(on: root)
        addAKTButterfly(on: root)
        addAKTStone(on: root)
        addAKTSoil(on: root)
        addAKTCloth(on: root)
        addAKTBase(on: root)
        addAKTShadow(on: root)
        polishSoftHuckleberryRowMossCrestMaterials(on: root)
    }

    private static func addAKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHuckleberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKTStems(on root: SCNNode) {
        if root.childNode(withName: "htAKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHuckleberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHuckleberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKTBees(on root: SCNNode) {
        if root.childNode(withName: "htAKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHuckleberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKTDew(on root: SCNNode) {
        if root.childNode(withName: "htAKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHuckleberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHuckleberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHuckleberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKTStone(on root: SCNNode) {
        if root.childNode(withName: "htAKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHuckleberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHuckleberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHuckleberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKTBase(on root: SCNNode) {
        if root.childNode(withName: "htAKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHuckleberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHuckleberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHuckleberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

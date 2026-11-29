import SceneKit
import UIKit

/// Soft HT SoftHarvestBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarvestBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPTBlooms(on: root)
        addDPTStems(on: root)
        addDPTLeaves(on: root)
        addDPTBees(on: root)
        addDPTDew(on: root)
        addDPTGrass(on: root)
        addDPTButterfly(on: root)
        addDPTStone(on: root)
        addDPTSoil(on: root)
        addDPTCloth(on: root)
        addDPTBase(on: root)
        addDPTShadow(on: root)
        polishSoftHarvestBasketMossCrestMaterials(on: root)
    }

    private static func addDPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarvestBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPTStems(on root: SCNNode) {
        if root.childNode(withName: "htDPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarvestBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarvestBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPTBees(on root: SCNNode) {
        if root.childNode(withName: "htDPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarvestBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPTDew(on root: SCNNode) {
        if root.childNode(withName: "htDPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarvestBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarvestBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarvestBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPTStone(on root: SCNNode) {
        if root.childNode(withName: "htDPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarvestBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHarvestBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHarvestBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPTBase(on root: SCNNode) {
        if root.childNode(withName: "htDPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHarvestBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHarvestBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarvestBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

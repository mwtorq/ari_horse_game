import SceneKit
import UIKit

/// Soft HT SoftHalterChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRTBlooms(on: root)
        addHRTStems(on: root)
        addHRTLeaves(on: root)
        addHRTBees(on: root)
        addHRTDew(on: root)
        addHRTGrass(on: root)
        addHRTButterfly(on: root)
        addHRTStone(on: root)
        addHRTSoil(on: root)
        addHRTCloth(on: root)
        addHRTBase(on: root)
        addHRTShadow(on: root)
        polishSoftHalterChainMossCrestMaterials(on: root)
    }

    private static func addHRTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRTStems(on root: SCNNode) {
        if root.childNode(withName: "htHRTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRTBees(on root: SCNNode) {
        if root.childNode(withName: "htHRTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRTDew(on root: SCNNode) {
        if root.childNode(withName: "htHRTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRTStone(on root: SCNNode) {
        if root.childNode(withName: "htHRTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRTBase(on root: SCNNode) {
        if root.childNode(withName: "htHRTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

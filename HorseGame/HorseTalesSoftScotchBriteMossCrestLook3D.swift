import SceneKit
import UIKit

/// Soft HT SoftScotchBriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScotchBriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTTBlooms(on: root)
        addCTTStems(on: root)
        addCTTLeaves(on: root)
        addCTTBees(on: root)
        addCTTDew(on: root)
        addCTTGrass(on: root)
        addCTTButterfly(on: root)
        addCTTStone(on: root)
        addCTTSoil(on: root)
        addCTTCloth(on: root)
        addCTTBase(on: root)
        addCTTShadow(on: root)
        polishSoftScotchBriteMossCrestMaterials(on: root)
    }

    private static func addCTTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScotchBriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTTStems(on root: SCNNode) {
        if root.childNode(withName: "htCTTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScotchBriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScotchBriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTTBees(on root: SCNNode) {
        if root.childNode(withName: "htCTTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScotchBriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTTDew(on root: SCNNode) {
        if root.childNode(withName: "htCTTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScotchBriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScotchBriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScotchBriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTTStone(on root: SCNNode) {
        if root.childNode(withName: "htCTTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScotchBriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScotchBriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScotchBriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTTBase(on root: SCNNode) {
        if root.childNode(withName: "htCTTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScotchBriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScotchBriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScotchBriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

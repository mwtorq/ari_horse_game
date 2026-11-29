import SceneKit
import UIKit

/// Soft HT SoftNeedleShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCTBlooms(on: root)
        addKCTStems(on: root)
        addKCTLeaves(on: root)
        addKCTBees(on: root)
        addKCTDew(on: root)
        addKCTGrass(on: root)
        addKCTButterfly(on: root)
        addKCTStone(on: root)
        addKCTSoil(on: root)
        addKCTCloth(on: root)
        addKCTBase(on: root)
        addKCTShadow(on: root)
        polishSoftNeedleShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKCTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCTStems(on root: SCNNode) {
        if root.childNode(withName: "htKCTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCTBees(on root: SCNNode) {
        if root.childNode(withName: "htKCTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCTDew(on root: SCNNode) {
        if root.childNode(withName: "htKCTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCTStone(on root: SCNNode) {
        if root.childNode(withName: "htKCTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCTBase(on root: SCNNode) {
        if root.childNode(withName: "htKCTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

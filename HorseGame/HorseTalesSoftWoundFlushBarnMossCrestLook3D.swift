import SceneKit
import UIKit

/// Soft HT SoftWoundFlushBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoundFlushBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDTBlooms(on: root)
        addGDTStems(on: root)
        addGDTLeaves(on: root)
        addGDTBees(on: root)
        addGDTDew(on: root)
        addGDTGrass(on: root)
        addGDTButterfly(on: root)
        addGDTStone(on: root)
        addGDTSoil(on: root)
        addGDTCloth(on: root)
        addGDTBase(on: root)
        addGDTShadow(on: root)
        polishSoftWoundFlushBarnMossCrestMaterials(on: root)
    }

    private static func addGDTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoundFlushBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDTStems(on root: SCNNode) {
        if root.childNode(withName: "htGDTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoundFlushBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoundFlushBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDTBees(on root: SCNNode) {
        if root.childNode(withName: "htGDTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoundFlushBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDTDew(on root: SCNNode) {
        if root.childNode(withName: "htGDTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoundFlushBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoundFlushBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoundFlushBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDTStone(on root: SCNNode) {
        if root.childNode(withName: "htGDTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoundFlushBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoundFlushBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoundFlushBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDTBase(on root: SCNNode) {
        if root.childNode(withName: "htGDTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoundFlushBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoundFlushBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoundFlushBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

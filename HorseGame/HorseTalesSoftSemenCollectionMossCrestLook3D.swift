import SceneKit
import UIKit

/// Soft HT SoftSemenCollectionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSemenCollectionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBTBlooms(on: root)
        addGBTStems(on: root)
        addGBTLeaves(on: root)
        addGBTBees(on: root)
        addGBTDew(on: root)
        addGBTGrass(on: root)
        addGBTButterfly(on: root)
        addGBTStone(on: root)
        addGBTSoil(on: root)
        addGBTCloth(on: root)
        addGBTBase(on: root)
        addGBTShadow(on: root)
        polishSoftSemenCollectionMossCrestMaterials(on: root)
    }

    private static func addGBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSemenCollectionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBTStems(on root: SCNNode) {
        if root.childNode(withName: "htGBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSemenCollectionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSemenCollectionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBTBees(on root: SCNNode) {
        if root.childNode(withName: "htGBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSemenCollectionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBTDew(on root: SCNNode) {
        if root.childNode(withName: "htGBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSemenCollectionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSemenCollectionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSemenCollectionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBTStone(on root: SCNNode) {
        if root.childNode(withName: "htGBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSemenCollectionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSemenCollectionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSemenCollectionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBTBase(on root: SCNNode) {
        if root.childNode(withName: "htGBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSemenCollectionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSemenCollectionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSemenCollectionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

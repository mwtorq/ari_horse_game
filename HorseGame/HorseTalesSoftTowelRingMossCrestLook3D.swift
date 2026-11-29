import SceneKit
import UIKit

/// Soft HT SoftTowelRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTowelRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYTBlooms(on: root)
        addDYTStems(on: root)
        addDYTLeaves(on: root)
        addDYTBees(on: root)
        addDYTDew(on: root)
        addDYTGrass(on: root)
        addDYTButterfly(on: root)
        addDYTStone(on: root)
        addDYTSoil(on: root)
        addDYTCloth(on: root)
        addDYTBase(on: root)
        addDYTShadow(on: root)
        polishSoftTowelRingMossCrestMaterials(on: root)
    }

    private static func addDYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTowelRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYTStems(on root: SCNNode) {
        if root.childNode(withName: "htDYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTowelRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTowelRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYTBees(on root: SCNNode) {
        if root.childNode(withName: "htDYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTowelRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYTDew(on root: SCNNode) {
        if root.childNode(withName: "htDYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTowelRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTowelRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTowelRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYTStone(on root: SCNNode) {
        if root.childNode(withName: "htDYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTowelRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTowelRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTowelRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYTBase(on root: SCNNode) {
        if root.childNode(withName: "htDYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTowelRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTowelRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTowelRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

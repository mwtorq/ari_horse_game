import SceneKit
import UIKit

/// Soft HT SoftButterflyPuddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterflyPuddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRTBlooms(on: root)
        addDRTStems(on: root)
        addDRTLeaves(on: root)
        addDRTBees(on: root)
        addDRTDew(on: root)
        addDRTGrass(on: root)
        addDRTButterfly(on: root)
        addDRTStone(on: root)
        addDRTSoil(on: root)
        addDRTCloth(on: root)
        addDRTBase(on: root)
        addDRTShadow(on: root)
        polishSoftButterflyPuddleMossCrestMaterials(on: root)
    }

    private static func addDRTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterflyPuddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRTStems(on root: SCNNode) {
        if root.childNode(withName: "htDRTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterflyPuddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterflyPuddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRTBees(on root: SCNNode) {
        if root.childNode(withName: "htDRTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterflyPuddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRTDew(on root: SCNNode) {
        if root.childNode(withName: "htDRTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterflyPuddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterflyPuddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterflyPuddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRTStone(on root: SCNNode) {
        if root.childNode(withName: "htDRTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterflyPuddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyPuddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyPuddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRTBase(on root: SCNNode) {
        if root.childNode(withName: "htDRTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyPuddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softButterflyPuddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterflyPuddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

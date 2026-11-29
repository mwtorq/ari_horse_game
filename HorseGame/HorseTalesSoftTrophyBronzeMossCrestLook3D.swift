import SceneKit
import UIKit

/// Soft HT SoftTrophyBronzeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyBronzeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPTBlooms(on: root)
        addIPTStems(on: root)
        addIPTLeaves(on: root)
        addIPTBees(on: root)
        addIPTDew(on: root)
        addIPTGrass(on: root)
        addIPTButterfly(on: root)
        addIPTStone(on: root)
        addIPTSoil(on: root)
        addIPTCloth(on: root)
        addIPTBase(on: root)
        addIPTShadow(on: root)
        polishSoftTrophyBronzeMossCrestMaterials(on: root)
    }

    private static func addIPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyBronzeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPTStems(on root: SCNNode) {
        if root.childNode(withName: "htIPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyBronzeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyBronzeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPTBees(on root: SCNNode) {
        if root.childNode(withName: "htIPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyBronzeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPTDew(on root: SCNNode) {
        if root.childNode(withName: "htIPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyBronzeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyBronzeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyBronzeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPTStone(on root: SCNNode) {
        if root.childNode(withName: "htIPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyBronzeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyBronzeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyBronzeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPTBase(on root: SCNNode) {
        if root.childNode(withName: "htIPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyBronzeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyBronzeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyBronzeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

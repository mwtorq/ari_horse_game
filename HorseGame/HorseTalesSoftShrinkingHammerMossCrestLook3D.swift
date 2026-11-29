import SceneKit
import UIKit

/// Soft HT SoftShrinkingHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShrinkingHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETTBlooms(on: root)
        addETTStems(on: root)
        addETTLeaves(on: root)
        addETTBees(on: root)
        addETTDew(on: root)
        addETTGrass(on: root)
        addETTButterfly(on: root)
        addETTStone(on: root)
        addETTSoil(on: root)
        addETTCloth(on: root)
        addETTBase(on: root)
        addETTShadow(on: root)
        polishSoftShrinkingHammerMossCrestMaterials(on: root)
    }

    private static func addETTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShrinkingHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETTStems(on root: SCNNode) {
        if root.childNode(withName: "htETTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShrinkingHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShrinkingHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETTBees(on root: SCNNode) {
        if root.childNode(withName: "htETTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShrinkingHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETTDew(on root: SCNNode) {
        if root.childNode(withName: "htETTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShrinkingHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETTGrass(on root: SCNNode) {
        if root.childNode(withName: "htETTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShrinkingHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShrinkingHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETTStone(on root: SCNNode) {
        if root.childNode(withName: "htETTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShrinkingHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETTSoil(on root: SCNNode) {
        if root.childNode(withName: "htETTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShrinkingHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETTCloth(on root: SCNNode) {
        if root.childNode(withName: "htETTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShrinkingHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETTBase(on root: SCNNode) {
        if root.childNode(withName: "htETTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShrinkingHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETTShadow(on root: SCNNode) {
        if root.childNode(withName: "htETTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShrinkingHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShrinkingHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

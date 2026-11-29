import SceneKit
import UIKit

/// Soft HT SoftRoundingHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundingHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDQBlooms(on: root)
        addCDQStems(on: root)
        addCDQLeaves(on: root)
        addCDQBees(on: root)
        addCDQDew(on: root)
        addCDQGrass(on: root)
        addCDQButterfly(on: root)
        addCDQStone(on: root)
        addCDQSoil(on: root)
        addCDQCloth(on: root)
        addCDQBase(on: root)
        addCDQShadow(on: root)
        polishSoftRoundingHammerMossCrestMaterials(on: root)
    }

    private static func addCDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundingHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDQStems(on root: SCNNode) {
        if root.childNode(withName: "htCDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundingHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundingHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDQBees(on root: SCNNode) {
        if root.childNode(withName: "htCDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundingHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDQDew(on root: SCNNode) {
        if root.childNode(withName: "htCDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundingHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundingHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundingHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDQStone(on root: SCNNode) {
        if root.childNode(withName: "htCDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundingHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundingHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundingHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDQBase(on root: SCNNode) {
        if root.childNode(withName: "htCDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundingHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundingHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundingHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftBeetRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeetRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIYBlooms(on: root)
        addAIYStems(on: root)
        addAIYLeaves(on: root)
        addAIYBees(on: root)
        addAIYDew(on: root)
        addAIYGrass(on: root)
        addAIYButterfly(on: root)
        addAIYStone(on: root)
        addAIYSoil(on: root)
        addAIYCloth(on: root)
        addAIYBase(on: root)
        addAIYShadow(on: root)
        polishSoftBeetRowMossCrestMaterials(on: root)
    }

    private static func addAIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeetRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIYStems(on root: SCNNode) {
        if root.childNode(withName: "htAIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeetRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeetRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIYBees(on root: SCNNode) {
        if root.childNode(withName: "htAIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeetRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIYDew(on root: SCNNode) {
        if root.childNode(withName: "htAIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeetRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeetRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeetRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIYStone(on root: SCNNode) {
        if root.childNode(withName: "htAIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeetRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeetRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeetRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIYBase(on root: SCNNode) {
        if root.childNode(withName: "htAIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeetRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeetRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeetRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

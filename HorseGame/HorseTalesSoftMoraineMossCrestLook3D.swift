import SceneKit
import UIKit

/// Soft HT SoftMoraineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoraineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTkwBlooms(on: root)
        addTkwStems(on: root)
        addTkwLeaves(on: root)
        addTkwBees(on: root)
        addTkwDew(on: root)
        addTkwGrass(on: root)
        addTkwButterfly(on: root)
        addTkwStone(on: root)
        addTkwSoil(on: root)
        addTkwCloth(on: root)
        addTkwBase(on: root)
        addTkwShadow(on: root)
        polishSoftMoraineMossCrestMaterials(on: root)
    }

    private static func addTkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoraineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkwStems(on root: SCNNode) {
        if root.childNode(withName: "htTkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoraineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoraineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTkwBees(on root: SCNNode) {
        if root.childNode(withName: "htTkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoraineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkwDew(on root: SCNNode) {
        if root.childNode(withName: "htTkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoraineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoraineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoraineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkwStone(on root: SCNNode) {
        if root.childNode(withName: "htTkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoraineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMoraineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMoraineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkwBase(on root: SCNNode) {
        if root.childNode(withName: "htTkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMoraineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMoraineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoraineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

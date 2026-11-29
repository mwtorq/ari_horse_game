import SceneKit
import UIKit

/// Soft HT SoftTrophyShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPJBlooms(on: root)
        addIPJStems(on: root)
        addIPJLeaves(on: root)
        addIPJBees(on: root)
        addIPJDew(on: root)
        addIPJGrass(on: root)
        addIPJButterfly(on: root)
        addIPJStone(on: root)
        addIPJSoil(on: root)
        addIPJCloth(on: root)
        addIPJBase(on: root)
        addIPJShadow(on: root)
        polishSoftTrophyShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPJStems(on root: SCNNode) {
        if root.childNode(withName: "htIPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPJBees(on root: SCNNode) {
        if root.childNode(withName: "htIPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPJDew(on root: SCNNode) {
        if root.childNode(withName: "htIPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPJStone(on root: SCNNode) {
        if root.childNode(withName: "htIPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPJBase(on root: SCNNode) {
        if root.childNode(withName: "htIPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrophyShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

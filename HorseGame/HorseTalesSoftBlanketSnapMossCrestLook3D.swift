import SceneKit
import UIKit

/// Soft HT SoftBlanketSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQJBlooms(on: root)
        addHQJStems(on: root)
        addHQJLeaves(on: root)
        addHQJBees(on: root)
        addHQJDew(on: root)
        addHQJGrass(on: root)
        addHQJButterfly(on: root)
        addHQJStone(on: root)
        addHQJSoil(on: root)
        addHQJCloth(on: root)
        addHQJBase(on: root)
        addHQJShadow(on: root)
        polishSoftBlanketSnapMossCrestMaterials(on: root)
    }

    private static func addHQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQJStems(on root: SCNNode) {
        if root.childNode(withName: "htHQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQJBees(on root: SCNNode) {
        if root.childNode(withName: "htHQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQJDew(on root: SCNNode) {
        if root.childNode(withName: "htHQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQJStone(on root: SCNNode) {
        if root.childNode(withName: "htHQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQJBase(on root: SCNNode) {
        if root.childNode(withName: "htHQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

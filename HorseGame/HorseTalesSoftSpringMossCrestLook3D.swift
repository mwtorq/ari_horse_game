import SceneKit
import UIKit

/// Soft HT SoftSpringMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSpzBlooms(on: root)
        addSpzStems(on: root)
        addSpzLeaves(on: root)
        addSpzBees(on: root)
        addSpzDew(on: root)
        addSpzGrass(on: root)
        addSpzButterfly(on: root)
        addSpzStone(on: root)
        addSpzSoil(on: root)
        addSpzCloth(on: root)
        addSpzBase(on: root)
        addSpzShadow(on: root)
        polishSoftSpringMossCrestMaterials(on: root)
    }

    private static func addSpzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpzStems(on root: SCNNode) {
        if root.childNode(withName: "htSpzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpzBees(on root: SCNNode) {
        if root.childNode(withName: "htSpzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpzDew(on root: SCNNode) {
        if root.childNode(withName: "htSpzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpzGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpzStone(on root: SCNNode) {
        if root.childNode(withName: "htSpzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpzSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpringMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpzCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpringMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpzBase(on root: SCNNode) {
        if root.childNode(withName: "htSpzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpringMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpzShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpzShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpringMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

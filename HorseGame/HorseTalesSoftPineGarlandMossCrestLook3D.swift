import SceneKit
import UIKit

/// Soft HT SoftPineGarlandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineGarlandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDyjBlooms(on: root)
        addDyjStems(on: root)
        addDyjLeaves(on: root)
        addDyjBees(on: root)
        addDyjDew(on: root)
        addDyjGrass(on: root)
        addDyjButterfly(on: root)
        addDyjStone(on: root)
        addDyjSoil(on: root)
        addDyjCloth(on: root)
        addDyjBase(on: root)
        addDyjShadow(on: root)
        polishSoftPineGarlandMossCrestMaterials(on: root)
    }

    private static func addDyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineGarlandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyjStems(on root: SCNNode) {
        if root.childNode(withName: "htDyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineGarlandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineGarlandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDyjBees(on root: SCNNode) {
        if root.childNode(withName: "htDyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineGarlandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyjDew(on root: SCNNode) {
        if root.childNode(withName: "htDyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineGarlandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htDyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineGarlandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineGarlandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDyjStone(on root: SCNNode) {
        if root.childNode(withName: "htDyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineGarlandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htDyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPineGarlandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htDyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPineGarlandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyjBase(on root: SCNNode) {
        if root.childNode(withName: "htDyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPineGarlandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htDyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDyjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPineGarlandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPineGarlandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

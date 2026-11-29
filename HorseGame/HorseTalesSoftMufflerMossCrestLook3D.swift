import SceneKit
import UIKit

/// Soft HT SoftMufflerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMufflerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVyjBlooms(on: root)
        addVyjStems(on: root)
        addVyjLeaves(on: root)
        addVyjBees(on: root)
        addVyjDew(on: root)
        addVyjGrass(on: root)
        addVyjButterfly(on: root)
        addVyjStone(on: root)
        addVyjSoil(on: root)
        addVyjCloth(on: root)
        addVyjBase(on: root)
        addVyjShadow(on: root)
        polishSoftMufflerMossCrestMaterials(on: root)
    }

    private static func addVyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMufflerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyjStems(on root: SCNNode) {
        if root.childNode(withName: "htVyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMufflerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMufflerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVyjBees(on root: SCNNode) {
        if root.childNode(withName: "htVyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMufflerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyjDew(on root: SCNNode) {
        if root.childNode(withName: "htVyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMufflerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htVyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMufflerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMufflerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVyjStone(on root: SCNNode) {
        if root.childNode(withName: "htVyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMufflerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htVyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMufflerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htVyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMufflerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyjBase(on root: SCNNode) {
        if root.childNode(withName: "htVyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMufflerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htVyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVyjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMufflerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMufflerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

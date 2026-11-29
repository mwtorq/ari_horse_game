import SceneKit
import UIKit

/// Soft HT SoftTomatoRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTomatoRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJGBlooms(on: root)
        addAJGStems(on: root)
        addAJGLeaves(on: root)
        addAJGBees(on: root)
        addAJGDew(on: root)
        addAJGGrass(on: root)
        addAJGButterfly(on: root)
        addAJGStone(on: root)
        addAJGSoil(on: root)
        addAJGCloth(on: root)
        addAJGBase(on: root)
        addAJGShadow(on: root)
        polishSoftTomatoRowMossCrestMaterials(on: root)
    }

    private static func addAJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTomatoRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJGStems(on root: SCNNode) {
        if root.childNode(withName: "htAJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTomatoRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTomatoRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJGBees(on root: SCNNode) {
        if root.childNode(withName: "htAJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTomatoRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJGDew(on root: SCNNode) {
        if root.childNode(withName: "htAJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTomatoRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTomatoRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTomatoRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJGStone(on root: SCNNode) {
        if root.childNode(withName: "htAJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTomatoRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTomatoRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTomatoRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJGBase(on root: SCNNode) {
        if root.childNode(withName: "htAJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTomatoRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTomatoRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTomatoRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftChestnutRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChestnutRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALGBlooms(on: root)
        addALGStems(on: root)
        addALGLeaves(on: root)
        addALGBees(on: root)
        addALGDew(on: root)
        addALGGrass(on: root)
        addALGButterfly(on: root)
        addALGStone(on: root)
        addALGSoil(on: root)
        addALGCloth(on: root)
        addALGBase(on: root)
        addALGShadow(on: root)
        polishSoftChestnutRowMossCrestMaterials(on: root)
    }

    private static func addALGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softChestnutRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALGStems(on root: SCNNode) {
        if root.childNode(withName: "htALGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softChestnutRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softChestnutRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALGBees(on root: SCNNode) {
        if root.childNode(withName: "htALGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softChestnutRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALGDew(on root: SCNNode) {
        if root.childNode(withName: "htALGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softChestnutRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALGGrass(on root: SCNNode) {
        if root.childNode(withName: "htALGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softChestnutRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softChestnutRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALGStone(on root: SCNNode) {
        if root.childNode(withName: "htALGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softChestnutRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALGSoil(on root: SCNNode) {
        if root.childNode(withName: "htALGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChestnutRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALGCloth(on root: SCNNode) {
        if root.childNode(withName: "htALGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChestnutRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALGBase(on root: SCNNode) {
        if root.childNode(withName: "htALGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChestnutRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALGShadow(on root: SCNNode) {
        if root.childNode(withName: "htALGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softChestnutRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChestnutRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftHydrangeaBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHydrangeaBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANYBlooms(on: root)
        addANYStems(on: root)
        addANYLeaves(on: root)
        addANYBees(on: root)
        addANYDew(on: root)
        addANYGrass(on: root)
        addANYButterfly(on: root)
        addANYStone(on: root)
        addANYSoil(on: root)
        addANYCloth(on: root)
        addANYBase(on: root)
        addANYShadow(on: root)
        polishSoftHydrangeaBedMossCrestMaterials(on: root)
    }

    private static func addANYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHydrangeaBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANYStems(on root: SCNNode) {
        if root.childNode(withName: "htANYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHydrangeaBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHydrangeaBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANYBees(on root: SCNNode) {
        if root.childNode(withName: "htANYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHydrangeaBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANYDew(on root: SCNNode) {
        if root.childNode(withName: "htANYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHydrangeaBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANYGrass(on root: SCNNode) {
        if root.childNode(withName: "htANYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHydrangeaBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHydrangeaBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANYStone(on root: SCNNode) {
        if root.childNode(withName: "htANYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHydrangeaBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANYSoil(on root: SCNNode) {
        if root.childNode(withName: "htANYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydrangeaBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANYCloth(on root: SCNNode) {
        if root.childNode(withName: "htANYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydrangeaBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANYBase(on root: SCNNode) {
        if root.childNode(withName: "htANYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydrangeaBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANYShadow(on root: SCNNode) {
        if root.childNode(withName: "htANYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHydrangeaBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHydrangeaBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftPepperBushRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPepperBushRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJVBlooms(on: root)
        addAJVStems(on: root)
        addAJVLeaves(on: root)
        addAJVBees(on: root)
        addAJVDew(on: root)
        addAJVGrass(on: root)
        addAJVButterfly(on: root)
        addAJVStone(on: root)
        addAJVSoil(on: root)
        addAJVCloth(on: root)
        addAJVBase(on: root)
        addAJVShadow(on: root)
        polishSoftPepperBushRowMossCrestMaterials(on: root)
    }

    private static func addAJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPepperBushRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJVStems(on root: SCNNode) {
        if root.childNode(withName: "htAJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPepperBushRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPepperBushRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJVBees(on root: SCNNode) {
        if root.childNode(withName: "htAJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPepperBushRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJVDew(on root: SCNNode) {
        if root.childNode(withName: "htAJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPepperBushRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPepperBushRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPepperBushRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJVStone(on root: SCNNode) {
        if root.childNode(withName: "htAJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPepperBushRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPepperBushRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPepperBushRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJVBase(on root: SCNNode) {
        if root.childNode(withName: "htAJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPepperBushRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPepperBushRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPepperBushRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

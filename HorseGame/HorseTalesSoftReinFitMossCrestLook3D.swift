import SceneKit
import UIKit

/// Soft HT SoftReinFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUVBlooms(on: root)
        addHUVStems(on: root)
        addHUVLeaves(on: root)
        addHUVBees(on: root)
        addHUVDew(on: root)
        addHUVGrass(on: root)
        addHUVButterfly(on: root)
        addHUVStone(on: root)
        addHUVSoil(on: root)
        addHUVCloth(on: root)
        addHUVBase(on: root)
        addHUVShadow(on: root)
        polishSoftReinFitMossCrestMaterials(on: root)
    }

    private static func addHUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUVStems(on root: SCNNode) {
        if root.childNode(withName: "htHUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUVBees(on root: SCNNode) {
        if root.childNode(withName: "htHUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUVDew(on root: SCNNode) {
        if root.childNode(withName: "htHUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUVStone(on root: SCNNode) {
        if root.childNode(withName: "htHUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUVBase(on root: SCNNode) {
        if root.childNode(withName: "htHUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

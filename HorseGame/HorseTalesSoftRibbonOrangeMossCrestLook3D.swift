import SceneKit
import UIKit

/// Soft HT SoftRibbonOrangeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonOrangeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINVBlooms(on: root)
        addINVStems(on: root)
        addINVLeaves(on: root)
        addINVBees(on: root)
        addINVDew(on: root)
        addINVGrass(on: root)
        addINVButterfly(on: root)
        addINVStone(on: root)
        addINVSoil(on: root)
        addINVCloth(on: root)
        addINVBase(on: root)
        addINVShadow(on: root)
        polishSoftRibbonOrangeMossCrestMaterials(on: root)
    }

    private static func addINVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonOrangeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINVStems(on root: SCNNode) {
        if root.childNode(withName: "htINVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonOrangeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonOrangeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINVBees(on root: SCNNode) {
        if root.childNode(withName: "htINVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonOrangeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINVDew(on root: SCNNode) {
        if root.childNode(withName: "htINVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonOrangeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINVGrass(on root: SCNNode) {
        if root.childNode(withName: "htINVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonOrangeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonOrangeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINVStone(on root: SCNNode) {
        if root.childNode(withName: "htINVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonOrangeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINVSoil(on root: SCNNode) {
        if root.childNode(withName: "htINVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonOrangeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINVCloth(on root: SCNNode) {
        if root.childNode(withName: "htINVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonOrangeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINVBase(on root: SCNNode) {
        if root.childNode(withName: "htINVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonOrangeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINVShadow(on root: SCNNode) {
        if root.childNode(withName: "htINVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonOrangeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonOrangeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftPanelClampBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPanelClampBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUYBlooms(on: root)
        addEUYStems(on: root)
        addEUYLeaves(on: root)
        addEUYBees(on: root)
        addEUYDew(on: root)
        addEUYGrass(on: root)
        addEUYButterfly(on: root)
        addEUYStone(on: root)
        addEUYSoil(on: root)
        addEUYCloth(on: root)
        addEUYBase(on: root)
        addEUYShadow(on: root)
        polishSoftPanelClampBodyMossCrestMaterials(on: root)
    }

    private static func addEUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPanelClampBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUYStems(on root: SCNNode) {
        if root.childNode(withName: "htEUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPanelClampBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPanelClampBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUYBees(on root: SCNNode) {
        if root.childNode(withName: "htEUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPanelClampBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUYDew(on root: SCNNode) {
        if root.childNode(withName: "htEUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPanelClampBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPanelClampBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPanelClampBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUYStone(on root: SCNNode) {
        if root.childNode(withName: "htEUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPanelClampBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPanelClampBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPanelClampBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUYBase(on root: SCNNode) {
        if root.childNode(withName: "htEUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPanelClampBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPanelClampBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPanelClampBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

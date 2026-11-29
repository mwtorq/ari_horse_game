import SceneKit
import UIKit

/// Soft HT SoftHoldDownClampBodyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoldDownClampBodyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEURBlooms(on: root)
        addEURStems(on: root)
        addEURLeaves(on: root)
        addEURBees(on: root)
        addEURDew(on: root)
        addEURGrass(on: root)
        addEURButterfly(on: root)
        addEURStone(on: root)
        addEURSoil(on: root)
        addEURCloth(on: root)
        addEURBase(on: root)
        addEURShadow(on: root)
        polishSoftHoldDownClampBodyMossCrestMaterials(on: root)
    }

    private static func addEURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoldDownClampBodyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEURStems(on root: SCNNode) {
        if root.childNode(withName: "htEURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoldDownClampBodyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoldDownClampBodyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEURBees(on root: SCNNode) {
        if root.childNode(withName: "htEURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoldDownClampBodyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEURDew(on root: SCNNode) {
        if root.childNode(withName: "htEURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoldDownClampBodyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEURGrass(on root: SCNNode) {
        if root.childNode(withName: "htEURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoldDownClampBodyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoldDownClampBodyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEURStone(on root: SCNNode) {
        if root.childNode(withName: "htEURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoldDownClampBodyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEURSoil(on root: SCNNode) {
        if root.childNode(withName: "htEURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoldDownClampBodyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEURCloth(on root: SCNNode) {
        if root.childNode(withName: "htEURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoldDownClampBodyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEURBase(on root: SCNNode) {
        if root.childNode(withName: "htEURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoldDownClampBodyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEURShadow(on root: SCNNode) {
        if root.childNode(withName: "htEURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEURShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoldDownClampBodyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoldDownClampBodyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

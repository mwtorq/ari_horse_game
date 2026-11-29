import SceneKit
import UIKit

/// Soft HT SoftMustardPotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustardPotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDURBlooms(on: root)
        addDURStems(on: root)
        addDURLeaves(on: root)
        addDURBees(on: root)
        addDURDew(on: root)
        addDURGrass(on: root)
        addDURButterfly(on: root)
        addDURStone(on: root)
        addDURSoil(on: root)
        addDURCloth(on: root)
        addDURBase(on: root)
        addDURShadow(on: root)
        polishSoftMustardPotMossCrestMaterials(on: root)
    }

    private static func addDURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustardPotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDURStems(on root: SCNNode) {
        if root.childNode(withName: "htDURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustardPotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustardPotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDURBees(on root: SCNNode) {
        if root.childNode(withName: "htDURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustardPotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDURDew(on root: SCNNode) {
        if root.childNode(withName: "htDURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustardPotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDURGrass(on root: SCNNode) {
        if root.childNode(withName: "htDURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustardPotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustardPotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDURStone(on root: SCNNode) {
        if root.childNode(withName: "htDURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustardPotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDURSoil(on root: SCNNode) {
        if root.childNode(withName: "htDURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardPotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDURCloth(on root: SCNNode) {
        if root.childNode(withName: "htDURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardPotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDURBase(on root: SCNNode) {
        if root.childNode(withName: "htDURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardPotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDURShadow(on root: SCNNode) {
        if root.childNode(withName: "htDURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDURShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMustardPotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustardPotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

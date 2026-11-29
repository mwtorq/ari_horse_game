import SceneKit
import UIKit

/// Soft HT SoftEmblemPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJURBlooms(on: root)
        addJURStems(on: root)
        addJURLeaves(on: root)
        addJURBees(on: root)
        addJURDew(on: root)
        addJURGrass(on: root)
        addJURButterfly(on: root)
        addJURStone(on: root)
        addJURSoil(on: root)
        addJURCloth(on: root)
        addJURBase(on: root)
        addJURShadow(on: root)
        polishSoftEmblemPinBarnMossCrestMaterials(on: root)
    }

    private static func addJURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJURStems(on root: SCNNode) {
        if root.childNode(withName: "htJURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJURBees(on root: SCNNode) {
        if root.childNode(withName: "htJURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJURDew(on root: SCNNode) {
        if root.childNode(withName: "htJURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJURGrass(on root: SCNNode) {
        if root.childNode(withName: "htJURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJURStone(on root: SCNNode) {
        if root.childNode(withName: "htJURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJURSoil(on root: SCNNode) {
        if root.childNode(withName: "htJURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJURCloth(on root: SCNNode) {
        if root.childNode(withName: "htJURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJURBase(on root: SCNNode) {
        if root.childNode(withName: "htJURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJURShadow(on root: SCNNode) {
        if root.childNode(withName: "htJURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJURShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEmblemPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

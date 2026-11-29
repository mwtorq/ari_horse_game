import SceneKit
import UIKit

/// Soft HT SoftTrailerFirstAidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerFirstAidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFURBlooms(on: root)
        addFURStems(on: root)
        addFURLeaves(on: root)
        addFURBees(on: root)
        addFURDew(on: root)
        addFURGrass(on: root)
        addFURButterfly(on: root)
        addFURStone(on: root)
        addFURSoil(on: root)
        addFURCloth(on: root)
        addFURBase(on: root)
        addFURShadow(on: root)
        polishSoftTrailerFirstAidMossCrestMaterials(on: root)
    }

    private static func addFURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerFirstAidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFURStems(on root: SCNNode) {
        if root.childNode(withName: "htFURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerFirstAidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerFirstAidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFURBees(on root: SCNNode) {
        if root.childNode(withName: "htFURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerFirstAidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFURDew(on root: SCNNode) {
        if root.childNode(withName: "htFURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerFirstAidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFURGrass(on root: SCNNode) {
        if root.childNode(withName: "htFURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerFirstAidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerFirstAidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFURStone(on root: SCNNode) {
        if root.childNode(withName: "htFURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerFirstAidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFURSoil(on root: SCNNode) {
        if root.childNode(withName: "htFURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerFirstAidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFURCloth(on root: SCNNode) {
        if root.childNode(withName: "htFURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerFirstAidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFURBase(on root: SCNNode) {
        if root.childNode(withName: "htFURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerFirstAidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFURShadow(on root: SCNNode) {
        if root.childNode(withName: "htFURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFURShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailerFirstAidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerFirstAidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

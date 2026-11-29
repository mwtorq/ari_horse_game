import SceneKit
import UIKit

/// Soft HT SoftStirrupPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBURBlooms(on: root)
        addBURStems(on: root)
        addBURLeaves(on: root)
        addBURBees(on: root)
        addBURDew(on: root)
        addBURGrass(on: root)
        addBURButterfly(on: root)
        addBURStone(on: root)
        addBURSoil(on: root)
        addBURCloth(on: root)
        addBURBase(on: root)
        addBURShadow(on: root)
        polishSoftStirrupPadMossCrestMaterials(on: root)
    }

    private static func addBURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBURStems(on root: SCNNode) {
        if root.childNode(withName: "htBURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBURBees(on root: SCNNode) {
        if root.childNode(withName: "htBURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBURDew(on root: SCNNode) {
        if root.childNode(withName: "htBURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBURGrass(on root: SCNNode) {
        if root.childNode(withName: "htBURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBURStone(on root: SCNNode) {
        if root.childNode(withName: "htBURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBURSoil(on root: SCNNode) {
        if root.childNode(withName: "htBURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBURCloth(on root: SCNNode) {
        if root.childNode(withName: "htBURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBURBase(on root: SCNNode) {
        if root.childNode(withName: "htBURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBURShadow(on root: SCNNode) {
        if root.childNode(withName: "htBURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBURShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

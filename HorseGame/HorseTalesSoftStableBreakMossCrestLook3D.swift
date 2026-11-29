import SceneKit
import UIKit

/// Soft HT SoftStableBreakMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableBreakMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSIBlooms(on: root)
        addGSIStems(on: root)
        addGSILeaves(on: root)
        addGSIBees(on: root)
        addGSIDew(on: root)
        addGSIGrass(on: root)
        addGSIButterfly(on: root)
        addGSIStone(on: root)
        addGSISoil(on: root)
        addGSICloth(on: root)
        addGSIBase(on: root)
        addGSIShadow(on: root)
        polishSoftStableBreakMossCrestMaterials(on: root)
    }

    private static func addGSIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableBreakMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSIStems(on root: SCNNode) {
        if root.childNode(withName: "htGSIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableBreakMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableBreakMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSIBees(on root: SCNNode) {
        if root.childNode(withName: "htGSIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableBreakMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSIDew(on root: SCNNode) {
        if root.childNode(withName: "htGSIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableBreakMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableBreakMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableBreakMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSIStone(on root: SCNNode) {
        if root.childNode(withName: "htGSIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableBreakMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSISoil(on root: SCNNode) {
        if root.childNode(withName: "htGSISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBreakMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSICloth(on root: SCNNode) {
        if root.childNode(withName: "htGSICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBreakMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSIBase(on root: SCNNode) {
        if root.childNode(withName: "htGSIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBreakMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableBreakMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableBreakMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftPennantBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVIBlooms(on: root)
        addIVIStems(on: root)
        addIVILeaves(on: root)
        addIVIBees(on: root)
        addIVIDew(on: root)
        addIVIGrass(on: root)
        addIVIButterfly(on: root)
        addIVIStone(on: root)
        addIVISoil(on: root)
        addIVICloth(on: root)
        addIVIBase(on: root)
        addIVIShadow(on: root)
        polishSoftPennantBrushMossCrestMaterials(on: root)
    }

    private static func addIVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVIStems(on root: SCNNode) {
        if root.childNode(withName: "htIVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVIBees(on root: SCNNode) {
        if root.childNode(withName: "htIVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVIDew(on root: SCNNode) {
        if root.childNode(withName: "htIVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVIStone(on root: SCNNode) {
        if root.childNode(withName: "htIVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVISoil(on root: SCNNode) {
        if root.childNode(withName: "htIVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVICloth(on root: SCNNode) {
        if root.childNode(withName: "htIVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVIBase(on root: SCNNode) {
        if root.childNode(withName: "htIVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennantBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

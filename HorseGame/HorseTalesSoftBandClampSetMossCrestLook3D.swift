import SceneKit
import UIKit

/// Soft HT SoftBandClampSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandClampSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFPBlooms(on: root)
        addDFPStems(on: root)
        addDFPLeaves(on: root)
        addDFPBees(on: root)
        addDFPDew(on: root)
        addDFPGrass(on: root)
        addDFPButterfly(on: root)
        addDFPStone(on: root)
        addDFPSoil(on: root)
        addDFPCloth(on: root)
        addDFPBase(on: root)
        addDFPShadow(on: root)
        polishSoftBandClampSetMossCrestMaterials(on: root)
    }

    private static func addDFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandClampSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFPStems(on root: SCNNode) {
        if root.childNode(withName: "htDFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandClampSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandClampSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFPBees(on root: SCNNode) {
        if root.childNode(withName: "htDFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandClampSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFPDew(on root: SCNNode) {
        if root.childNode(withName: "htDFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandClampSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandClampSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandClampSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFPStone(on root: SCNNode) {
        if root.childNode(withName: "htDFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandClampSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandClampSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandClampSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFPBase(on root: SCNNode) {
        if root.childNode(withName: "htDFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandClampSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandClampSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandClampSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftZincOxideCreamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZincOxideCreamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIVBlooms(on: root)
        addCIVStems(on: root)
        addCIVLeaves(on: root)
        addCIVBees(on: root)
        addCIVDew(on: root)
        addCIVGrass(on: root)
        addCIVButterfly(on: root)
        addCIVStone(on: root)
        addCIVSoil(on: root)
        addCIVCloth(on: root)
        addCIVBase(on: root)
        addCIVShadow(on: root)
        polishSoftZincOxideCreamMossCrestMaterials(on: root)
    }

    private static func addCIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softZincOxideCreamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIVStems(on root: SCNNode) {
        if root.childNode(withName: "htCIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softZincOxideCreamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softZincOxideCreamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIVBees(on root: SCNNode) {
        if root.childNode(withName: "htCIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softZincOxideCreamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIVDew(on root: SCNNode) {
        if root.childNode(withName: "htCIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softZincOxideCreamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softZincOxideCreamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softZincOxideCreamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIVStone(on root: SCNNode) {
        if root.childNode(withName: "htCIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softZincOxideCreamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZincOxideCreamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZincOxideCreamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIVBase(on root: SCNNode) {
        if root.childNode(withName: "htCIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZincOxideCreamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softZincOxideCreamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZincOxideCreamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

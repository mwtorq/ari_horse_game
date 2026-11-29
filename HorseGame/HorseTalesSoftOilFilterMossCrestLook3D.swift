import SceneKit
import UIKit

/// Soft HT SoftOilFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOilFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQVBlooms(on: root)
        addCQVStems(on: root)
        addCQVLeaves(on: root)
        addCQVBees(on: root)
        addCQVDew(on: root)
        addCQVGrass(on: root)
        addCQVButterfly(on: root)
        addCQVStone(on: root)
        addCQVSoil(on: root)
        addCQVCloth(on: root)
        addCQVBase(on: root)
        addCQVShadow(on: root)
        polishSoftOilFilterMossCrestMaterials(on: root)
    }

    private static func addCQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOilFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQVStems(on root: SCNNode) {
        if root.childNode(withName: "htCQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOilFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOilFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQVBees(on root: SCNNode) {
        if root.childNode(withName: "htCQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOilFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQVDew(on root: SCNNode) {
        if root.childNode(withName: "htCQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOilFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOilFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOilFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQVStone(on root: SCNNode) {
        if root.childNode(withName: "htCQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOilFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQVBase(on root: SCNNode) {
        if root.childNode(withName: "htCQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOilFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOilFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

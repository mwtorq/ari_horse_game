import SceneKit
import UIKit

/// Soft HT SoftBandClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUVBlooms(on: root)
        addCUVStems(on: root)
        addCUVLeaves(on: root)
        addCUVBees(on: root)
        addCUVDew(on: root)
        addCUVGrass(on: root)
        addCUVButterfly(on: root)
        addCUVStone(on: root)
        addCUVSoil(on: root)
        addCUVCloth(on: root)
        addCUVBase(on: root)
        addCUVShadow(on: root)
        polishSoftBandClampMossCrestMaterials(on: root)
    }

    private static func addCUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUVStems(on root: SCNNode) {
        if root.childNode(withName: "htCUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUVBees(on root: SCNNode) {
        if root.childNode(withName: "htCUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUVDew(on root: SCNNode) {
        if root.childNode(withName: "htCUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUVStone(on root: SCNNode) {
        if root.childNode(withName: "htCUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUVBase(on root: SCNNode) {
        if root.childNode(withName: "htCUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

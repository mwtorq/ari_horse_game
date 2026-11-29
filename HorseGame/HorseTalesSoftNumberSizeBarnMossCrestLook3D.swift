import SceneKit
import UIKit

/// Soft HT SoftNumberSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMSBlooms(on: root)
        addIMSStems(on: root)
        addIMSLeaves(on: root)
        addIMSBees(on: root)
        addIMSDew(on: root)
        addIMSGrass(on: root)
        addIMSButterfly(on: root)
        addIMSStone(on: root)
        addIMSSoil(on: root)
        addIMSCloth(on: root)
        addIMSBase(on: root)
        addIMSShadow(on: root)
        polishSoftNumberSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMSStems(on root: SCNNode) {
        if root.childNode(withName: "htIMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMSBees(on root: SCNNode) {
        if root.childNode(withName: "htIMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMSDew(on root: SCNNode) {
        if root.childNode(withName: "htIMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMSStone(on root: SCNNode) {
        if root.childNode(withName: "htIMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMSBase(on root: SCNNode) {
        if root.childNode(withName: "htIMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNumberSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

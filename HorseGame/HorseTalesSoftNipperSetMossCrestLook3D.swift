import SceneKit
import UIKit

/// Soft HT SoftNipperSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNipperSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCRBlooms(on: root)
        addCCRStems(on: root)
        addCCRLeaves(on: root)
        addCCRBees(on: root)
        addCCRDew(on: root)
        addCCRGrass(on: root)
        addCCRButterfly(on: root)
        addCCRStone(on: root)
        addCCRSoil(on: root)
        addCCRCloth(on: root)
        addCCRBase(on: root)
        addCCRShadow(on: root)
        polishSoftNipperSetMossCrestMaterials(on: root)
    }

    private static func addCCRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNipperSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCRStems(on root: SCNNode) {
        if root.childNode(withName: "htCCRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNipperSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNipperSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCRBees(on root: SCNNode) {
        if root.childNode(withName: "htCCRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNipperSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCRDew(on root: SCNNode) {
        if root.childNode(withName: "htCCRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNipperSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNipperSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNipperSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCRStone(on root: SCNNode) {
        if root.childNode(withName: "htCCRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNipperSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNipperSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNipperSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCRBase(on root: SCNNode) {
        if root.childNode(withName: "htCCRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNipperSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCRShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNipperSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNipperSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

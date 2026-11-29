import SceneKit
import UIKit

/// Soft HT SoftPlainStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlainStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGRBlooms(on: root)
        addCGRStems(on: root)
        addCGRLeaves(on: root)
        addCGRBees(on: root)
        addCGRDew(on: root)
        addCGRGrass(on: root)
        addCGRButterfly(on: root)
        addCGRStone(on: root)
        addCGRSoil(on: root)
        addCGRCloth(on: root)
        addCGRBase(on: root)
        addCGRShadow(on: root)
        polishSoftPlainStampMossCrestMaterials(on: root)
    }

    private static func addCGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlainStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGRStems(on root: SCNNode) {
        if root.childNode(withName: "htCGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlainStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlainStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGRBees(on root: SCNNode) {
        if root.childNode(withName: "htCGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlainStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGRDew(on root: SCNNode) {
        if root.childNode(withName: "htCGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlainStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlainStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlainStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGRStone(on root: SCNNode) {
        if root.childNode(withName: "htCGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlainStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlainStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlainStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGRBase(on root: SCNNode) {
        if root.childNode(withName: "htCGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlainStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGRShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlainStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlainStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftUltrasoundGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUltrasoundGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLVBlooms(on: root)
        addCLVStems(on: root)
        addCLVLeaves(on: root)
        addCLVBees(on: root)
        addCLVDew(on: root)
        addCLVGrass(on: root)
        addCLVButterfly(on: root)
        addCLVStone(on: root)
        addCLVSoil(on: root)
        addCLVCloth(on: root)
        addCLVBase(on: root)
        addCLVShadow(on: root)
        polishSoftUltrasoundGelMossCrestMaterials(on: root)
    }

    private static func addCLVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softUltrasoundGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLVStems(on root: SCNNode) {
        if root.childNode(withName: "htCLVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softUltrasoundGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softUltrasoundGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLVBees(on root: SCNNode) {
        if root.childNode(withName: "htCLVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softUltrasoundGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLVDew(on root: SCNNode) {
        if root.childNode(withName: "htCLVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softUltrasoundGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softUltrasoundGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softUltrasoundGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLVStone(on root: SCNNode) {
        if root.childNode(withName: "htCLVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softUltrasoundGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUltrasoundGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUltrasoundGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLVBase(on root: SCNNode) {
        if root.childNode(withName: "htCLVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUltrasoundGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUltrasoundGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUltrasoundGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

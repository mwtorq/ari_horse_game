import SceneKit
import UIKit

/// Soft HT SoftExamGloveBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExamGloveBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLNBlooms(on: root)
        addCLNStems(on: root)
        addCLNLeaves(on: root)
        addCLNBees(on: root)
        addCLNDew(on: root)
        addCLNGrass(on: root)
        addCLNButterfly(on: root)
        addCLNStone(on: root)
        addCLNSoil(on: root)
        addCLNCloth(on: root)
        addCLNBase(on: root)
        addCLNShadow(on: root)
        polishSoftExamGloveBoxMossCrestMaterials(on: root)
    }

    private static func addCLNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softExamGloveBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLNStems(on root: SCNNode) {
        if root.childNode(withName: "htCLNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softExamGloveBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softExamGloveBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLNBees(on root: SCNNode) {
        if root.childNode(withName: "htCLNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softExamGloveBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLNDew(on root: SCNNode) {
        if root.childNode(withName: "htCLNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softExamGloveBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softExamGloveBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softExamGloveBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLNStone(on root: SCNNode) {
        if root.childNode(withName: "htCLNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softExamGloveBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softExamGloveBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softExamGloveBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLNBase(on root: SCNNode) {
        if root.childNode(withName: "htCLNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softExamGloveBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softExamGloveBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExamGloveBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

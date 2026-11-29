import SceneKit
import UIKit

/// Soft HT SoftLipLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLFBlooms(on: root)
        addKLFStems(on: root)
        addKLFLeaves(on: root)
        addKLFBees(on: root)
        addKLFDew(on: root)
        addKLFGrass(on: root)
        addKLFButterfly(on: root)
        addKLFStone(on: root)
        addKLFSoil(on: root)
        addKLFCloth(on: root)
        addKLFBase(on: root)
        addKLFShadow(on: root)
        polishSoftLipLabelMossCrestMaterials(on: root)
    }

    private static func addKLFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLFStems(on root: SCNNode) {
        if root.childNode(withName: "htKLFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLFBees(on root: SCNNode) {
        if root.childNode(withName: "htKLFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLFDew(on root: SCNNode) {
        if root.childNode(withName: "htKLFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLFStone(on root: SCNNode) {
        if root.childNode(withName: "htKLFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLFBase(on root: SCNNode) {
        if root.childNode(withName: "htKLFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

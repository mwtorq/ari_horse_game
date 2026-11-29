import SceneKit
import UIKit

/// Soft HT SoftGrainScrewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainScrewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVFBlooms(on: root)
        addGVFStems(on: root)
        addGVFLeaves(on: root)
        addGVFBees(on: root)
        addGVFDew(on: root)
        addGVFGrass(on: root)
        addGVFButterfly(on: root)
        addGVFStone(on: root)
        addGVFSoil(on: root)
        addGVFCloth(on: root)
        addGVFBase(on: root)
        addGVFShadow(on: root)
        polishSoftGrainScrewMossCrestMaterials(on: root)
    }

    private static func addGVFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainScrewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVFStems(on root: SCNNode) {
        if root.childNode(withName: "htGVFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainScrewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainScrewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVFBees(on root: SCNNode) {
        if root.childNode(withName: "htGVFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainScrewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVFDew(on root: SCNNode) {
        if root.childNode(withName: "htGVFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainScrewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainScrewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainScrewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVFStone(on root: SCNNode) {
        if root.childNode(withName: "htGVFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainScrewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainScrewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainScrewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVFBase(on root: SCNNode) {
        if root.childNode(withName: "htGVFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainScrewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrainScrewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainScrewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

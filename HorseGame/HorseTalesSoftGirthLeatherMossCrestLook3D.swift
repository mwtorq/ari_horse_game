import SceneKit
import UIKit

/// Soft HT SoftGirthLeatherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthLeatherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVFBlooms(on: root)
        addHVFStems(on: root)
        addHVFLeaves(on: root)
        addHVFBees(on: root)
        addHVFDew(on: root)
        addHVFGrass(on: root)
        addHVFButterfly(on: root)
        addHVFStone(on: root)
        addHVFSoil(on: root)
        addHVFCloth(on: root)
        addHVFBase(on: root)
        addHVFShadow(on: root)
        polishSoftGirthLeatherMossCrestMaterials(on: root)
    }

    private static func addHVFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthLeatherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVFStems(on root: SCNNode) {
        if root.childNode(withName: "htHVFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthLeatherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthLeatherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVFBees(on root: SCNNode) {
        if root.childNode(withName: "htHVFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthLeatherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVFDew(on root: SCNNode) {
        if root.childNode(withName: "htHVFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthLeatherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthLeatherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthLeatherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVFStone(on root: SCNNode) {
        if root.childNode(withName: "htHVFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthLeatherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthLeatherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthLeatherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVFBase(on root: SCNNode) {
        if root.childNode(withName: "htHVFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthLeatherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthLeatherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthLeatherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

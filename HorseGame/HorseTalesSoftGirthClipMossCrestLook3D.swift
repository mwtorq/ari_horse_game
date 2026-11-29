import SceneKit
import UIKit

/// Soft HT SoftGirthClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWFBlooms(on: root)
        addHWFStems(on: root)
        addHWFLeaves(on: root)
        addHWFBees(on: root)
        addHWFDew(on: root)
        addHWFGrass(on: root)
        addHWFButterfly(on: root)
        addHWFStone(on: root)
        addHWFSoil(on: root)
        addHWFCloth(on: root)
        addHWFBase(on: root)
        addHWFShadow(on: root)
        polishSoftGirthClipMossCrestMaterials(on: root)
    }

    private static func addHWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWFStems(on root: SCNNode) {
        if root.childNode(withName: "htHWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWFBees(on root: SCNNode) {
        if root.childNode(withName: "htHWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWFDew(on root: SCNNode) {
        if root.childNode(withName: "htHWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWFStone(on root: SCNNode) {
        if root.childNode(withName: "htHWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWFBase(on root: SCNNode) {
        if root.childNode(withName: "htHWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGirthClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

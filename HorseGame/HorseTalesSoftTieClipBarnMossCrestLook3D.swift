import SceneKit
import UIKit

/// Soft HT SoftTieClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILFBlooms(on: root)
        addILFStems(on: root)
        addILFLeaves(on: root)
        addILFBees(on: root)
        addILFDew(on: root)
        addILFGrass(on: root)
        addILFButterfly(on: root)
        addILFStone(on: root)
        addILFSoil(on: root)
        addILFCloth(on: root)
        addILFBase(on: root)
        addILFShadow(on: root)
        polishSoftTieClipBarnMossCrestMaterials(on: root)
    }

    private static func addILFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILFStems(on root: SCNNode) {
        if root.childNode(withName: "htILFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILFBees(on root: SCNNode) {
        if root.childNode(withName: "htILFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILFDew(on root: SCNNode) {
        if root.childNode(withName: "htILFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILFGrass(on root: SCNNode) {
        if root.childNode(withName: "htILFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILFStone(on root: SCNNode) {
        if root.childNode(withName: "htILFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILFSoil(on root: SCNNode) {
        if root.childNode(withName: "htILFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTieClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILFCloth(on root: SCNNode) {
        if root.childNode(withName: "htILFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTieClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILFBase(on root: SCNNode) {
        if root.childNode(withName: "htILFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTieClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILFShadow(on root: SCNNode) {
        if root.childNode(withName: "htILFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTieClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

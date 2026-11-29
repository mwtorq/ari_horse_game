import SceneKit
import UIKit

/// Soft HT SoftStripClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStripClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSFBlooms(on: root)
        addFSFStems(on: root)
        addFSFLeaves(on: root)
        addFSFBees(on: root)
        addFSFDew(on: root)
        addFSFGrass(on: root)
        addFSFButterfly(on: root)
        addFSFStone(on: root)
        addFSFSoil(on: root)
        addFSFCloth(on: root)
        addFSFBase(on: root)
        addFSFShadow(on: root)
        polishSoftStripClipBarnMossCrestMaterials(on: root)
    }

    private static func addFSFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStripClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSFStems(on root: SCNNode) {
        if root.childNode(withName: "htFSFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStripClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStripClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSFBees(on root: SCNNode) {
        if root.childNode(withName: "htFSFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStripClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSFDew(on root: SCNNode) {
        if root.childNode(withName: "htFSFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStripClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStripClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStripClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSFStone(on root: SCNNode) {
        if root.childNode(withName: "htFSFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStripClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStripClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStripClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSFBase(on root: SCNNode) {
        if root.childNode(withName: "htFSFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStripClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStripClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStripClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

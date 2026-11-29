import SceneKit
import UIKit

/// Soft HT SoftSaxonPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaxonPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPFBlooms(on: root)
        addBPFStems(on: root)
        addBPFLeaves(on: root)
        addBPFBees(on: root)
        addBPFDew(on: root)
        addBPFGrass(on: root)
        addBPFButterfly(on: root)
        addBPFStone(on: root)
        addBPFSoil(on: root)
        addBPFCloth(on: root)
        addBPFBase(on: root)
        addBPFShadow(on: root)
        polishSoftSaxonPigeonMossCrestMaterials(on: root)
    }

    private static func addBPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaxonPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPFStems(on root: SCNNode) {
        if root.childNode(withName: "htBPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaxonPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaxonPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPFBees(on root: SCNNode) {
        if root.childNode(withName: "htBPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaxonPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPFDew(on root: SCNNode) {
        if root.childNode(withName: "htBPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaxonPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaxonPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaxonPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPFStone(on root: SCNNode) {
        if root.childNode(withName: "htBPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaxonPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaxonPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaxonPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPFBase(on root: SCNNode) {
        if root.childNode(withName: "htBPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaxonPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSaxonPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaxonPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

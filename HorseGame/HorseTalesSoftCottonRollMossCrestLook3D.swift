import SceneKit
import UIKit

/// Soft HT SoftCottonRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCottonRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIFBlooms(on: root)
        addCIFStems(on: root)
        addCIFLeaves(on: root)
        addCIFBees(on: root)
        addCIFDew(on: root)
        addCIFGrass(on: root)
        addCIFButterfly(on: root)
        addCIFStone(on: root)
        addCIFSoil(on: root)
        addCIFCloth(on: root)
        addCIFBase(on: root)
        addCIFShadow(on: root)
        polishSoftCottonRollMossCrestMaterials(on: root)
    }

    private static func addCIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCottonRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIFStems(on root: SCNNode) {
        if root.childNode(withName: "htCIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCottonRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCottonRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIFBees(on root: SCNNode) {
        if root.childNode(withName: "htCIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCottonRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIFDew(on root: SCNNode) {
        if root.childNode(withName: "htCIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCottonRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCottonRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCottonRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIFStone(on root: SCNNode) {
        if root.childNode(withName: "htCIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCottonRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottonRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottonRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIFBase(on root: SCNNode) {
        if root.childNode(withName: "htCIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottonRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIFShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCottonRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCottonRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

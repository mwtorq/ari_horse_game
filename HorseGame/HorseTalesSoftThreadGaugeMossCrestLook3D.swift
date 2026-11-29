import SceneKit
import UIKit

/// Soft HT SoftThreadGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZFBlooms(on: root)
        addCZFStems(on: root)
        addCZFLeaves(on: root)
        addCZFBees(on: root)
        addCZFDew(on: root)
        addCZFGrass(on: root)
        addCZFButterfly(on: root)
        addCZFStone(on: root)
        addCZFSoil(on: root)
        addCZFCloth(on: root)
        addCZFBase(on: root)
        addCZFShadow(on: root)
        polishSoftThreadGaugeMossCrestMaterials(on: root)
    }

    private static func addCZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZFStems(on root: SCNNode) {
        if root.childNode(withName: "htCZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZFBees(on root: SCNNode) {
        if root.childNode(withName: "htCZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZFDew(on root: SCNNode) {
        if root.childNode(withName: "htCZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZFStone(on root: SCNNode) {
        if root.childNode(withName: "htCZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZFBase(on root: SCNNode) {
        if root.childNode(withName: "htCZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softThreadGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

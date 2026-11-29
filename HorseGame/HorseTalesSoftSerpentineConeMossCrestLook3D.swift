import SceneKit
import UIKit

/// Soft HT SoftSerpentineConeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSerpentineConeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZFBlooms(on: root)
        addAZFStems(on: root)
        addAZFLeaves(on: root)
        addAZFBees(on: root)
        addAZFDew(on: root)
        addAZFGrass(on: root)
        addAZFButterfly(on: root)
        addAZFStone(on: root)
        addAZFSoil(on: root)
        addAZFCloth(on: root)
        addAZFBase(on: root)
        addAZFShadow(on: root)
        polishSoftSerpentineConeMossCrestMaterials(on: root)
    }

    private static func addAZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSerpentineConeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZFStems(on root: SCNNode) {
        if root.childNode(withName: "htAZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSerpentineConeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSerpentineConeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZFBees(on root: SCNNode) {
        if root.childNode(withName: "htAZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSerpentineConeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZFDew(on root: SCNNode) {
        if root.childNode(withName: "htAZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSerpentineConeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSerpentineConeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSerpentineConeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZFStone(on root: SCNNode) {
        if root.childNode(withName: "htAZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSerpentineConeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSerpentineConeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSerpentineConeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZFBase(on root: SCNNode) {
        if root.childNode(withName: "htAZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSerpentineConeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSerpentineConeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSerpentineConeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

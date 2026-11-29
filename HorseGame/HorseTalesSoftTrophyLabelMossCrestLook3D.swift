import SceneKit
import UIKit

/// Soft HT SoftTrophyLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPFBlooms(on: root)
        addIPFStems(on: root)
        addIPFLeaves(on: root)
        addIPFBees(on: root)
        addIPFDew(on: root)
        addIPFGrass(on: root)
        addIPFButterfly(on: root)
        addIPFStone(on: root)
        addIPFSoil(on: root)
        addIPFCloth(on: root)
        addIPFBase(on: root)
        addIPFShadow(on: root)
        polishSoftTrophyLabelMossCrestMaterials(on: root)
    }

    private static func addIPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPFStems(on root: SCNNode) {
        if root.childNode(withName: "htIPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPFBees(on root: SCNNode) {
        if root.childNode(withName: "htIPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPFDew(on root: SCNNode) {
        if root.childNode(withName: "htIPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPFStone(on root: SCNNode) {
        if root.childNode(withName: "htIPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPFBase(on root: SCNNode) {
        if root.childNode(withName: "htIPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

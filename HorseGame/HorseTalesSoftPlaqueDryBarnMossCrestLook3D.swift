import SceneKit
import UIKit

/// Soft HT SoftPlaqueDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYFBlooms(on: root)
        addIYFStems(on: root)
        addIYFLeaves(on: root)
        addIYFBees(on: root)
        addIYFDew(on: root)
        addIYFGrass(on: root)
        addIYFButterfly(on: root)
        addIYFStone(on: root)
        addIYFSoil(on: root)
        addIYFCloth(on: root)
        addIYFBase(on: root)
        addIYFShadow(on: root)
        polishSoftPlaqueDryBarnMossCrestMaterials(on: root)
    }

    private static func addIYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYFStems(on root: SCNNode) {
        if root.childNode(withName: "htIYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYFBees(on root: SCNNode) {
        if root.childNode(withName: "htIYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYFDew(on root: SCNNode) {
        if root.childNode(withName: "htIYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYFStone(on root: SCNNode) {
        if root.childNode(withName: "htIYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYFBase(on root: SCNNode) {
        if root.childNode(withName: "htIYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftCrestLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVFBlooms(on: root)
        addJVFStems(on: root)
        addJVFLeaves(on: root)
        addJVFBees(on: root)
        addJVFDew(on: root)
        addJVFGrass(on: root)
        addJVFButterfly(on: root)
        addJVFStone(on: root)
        addJVFSoil(on: root)
        addJVFCloth(on: root)
        addJVFBase(on: root)
        addJVFShadow(on: root)
        polishSoftCrestLabelMossCrestMaterials(on: root)
    }

    private static func addJVFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVFStems(on root: SCNNode) {
        if root.childNode(withName: "htJVFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVFBees(on root: SCNNode) {
        if root.childNode(withName: "htJVFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVFDew(on root: SCNNode) {
        if root.childNode(withName: "htJVFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVFStone(on root: SCNNode) {
        if root.childNode(withName: "htJVFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVFBase(on root: SCNNode) {
        if root.childNode(withName: "htJVFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

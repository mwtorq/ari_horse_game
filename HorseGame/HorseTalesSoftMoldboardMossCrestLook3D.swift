import SceneKit
import UIKit

/// Soft HT SoftMoldboardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoldboardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAFBlooms(on: root)
        addCAFStems(on: root)
        addCAFLeaves(on: root)
        addCAFBees(on: root)
        addCAFDew(on: root)
        addCAFGrass(on: root)
        addCAFButterfly(on: root)
        addCAFStone(on: root)
        addCAFSoil(on: root)
        addCAFCloth(on: root)
        addCAFBase(on: root)
        addCAFShadow(on: root)
        polishSoftMoldboardMossCrestMaterials(on: root)
    }

    private static func addCAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoldboardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAFStems(on root: SCNNode) {
        if root.childNode(withName: "htCAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoldboardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoldboardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAFBees(on root: SCNNode) {
        if root.childNode(withName: "htCAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoldboardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAFDew(on root: SCNNode) {
        if root.childNode(withName: "htCAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoldboardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoldboardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoldboardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAFStone(on root: SCNNode) {
        if root.childNode(withName: "htCAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoldboardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMoldboardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMoldboardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAFBase(on root: SCNNode) {
        if root.childNode(withName: "htCAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMoldboardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMoldboardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoldboardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftGrapeTunnelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrapeTunnelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPFBlooms(on: root)
        addAPFStems(on: root)
        addAPFLeaves(on: root)
        addAPFBees(on: root)
        addAPFDew(on: root)
        addAPFGrass(on: root)
        addAPFButterfly(on: root)
        addAPFStone(on: root)
        addAPFSoil(on: root)
        addAPFCloth(on: root)
        addAPFBase(on: root)
        addAPFShadow(on: root)
        polishSoftGrapeTunnelMossCrestMaterials(on: root)
    }

    private static func addAPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrapeTunnelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPFStems(on root: SCNNode) {
        if root.childNode(withName: "htAPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrapeTunnelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrapeTunnelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPFBees(on root: SCNNode) {
        if root.childNode(withName: "htAPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrapeTunnelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPFDew(on root: SCNNode) {
        if root.childNode(withName: "htAPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrapeTunnelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrapeTunnelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrapeTunnelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPFStone(on root: SCNNode) {
        if root.childNode(withName: "htAPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrapeTunnelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrapeTunnelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrapeTunnelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPFBase(on root: SCNNode) {
        if root.childNode(withName: "htAPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrapeTunnelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGrapeTunnelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrapeTunnelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

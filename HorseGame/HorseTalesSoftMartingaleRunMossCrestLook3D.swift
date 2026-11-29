import SceneKit
import UIKit

/// Soft HT SoftMartingaleRunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleRunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJFBlooms(on: root)
        addFJFStems(on: root)
        addFJFLeaves(on: root)
        addFJFBees(on: root)
        addFJFDew(on: root)
        addFJFGrass(on: root)
        addFJFButterfly(on: root)
        addFJFStone(on: root)
        addFJFSoil(on: root)
        addFJFCloth(on: root)
        addFJFBase(on: root)
        addFJFShadow(on: root)
        polishSoftMartingaleRunMossCrestMaterials(on: root)
    }

    private static func addFJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleRunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJFStems(on root: SCNNode) {
        if root.childNode(withName: "htFJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleRunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleRunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJFBees(on root: SCNNode) {
        if root.childNode(withName: "htFJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleRunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJFDew(on root: SCNNode) {
        if root.childNode(withName: "htFJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleRunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleRunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleRunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJFStone(on root: SCNNode) {
        if root.childNode(withName: "htFJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleRunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleRunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleRunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJFBase(on root: SCNNode) {
        if root.childNode(withName: "htFJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleRunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleRunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleRunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftGloveTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEFBlooms(on: root)
        addIEFStems(on: root)
        addIEFLeaves(on: root)
        addIEFBees(on: root)
        addIEFDew(on: root)
        addIEFGrass(on: root)
        addIEFButterfly(on: root)
        addIEFStone(on: root)
        addIEFSoil(on: root)
        addIEFCloth(on: root)
        addIEFBase(on: root)
        addIEFShadow(on: root)
        polishSoftGloveTowelMossCrestMaterials(on: root)
    }

    private static func addIEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEFStems(on root: SCNNode) {
        if root.childNode(withName: "htIEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEFBees(on root: SCNNode) {
        if root.childNode(withName: "htIEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEFDew(on root: SCNNode) {
        if root.childNode(withName: "htIEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEFStone(on root: SCNNode) {
        if root.childNode(withName: "htIEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEFBase(on root: SCNNode) {
        if root.childNode(withName: "htIEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftBootPaddockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootPaddockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFBBlooms(on: root)
        addIFBStems(on: root)
        addIFBLeaves(on: root)
        addIFBBees(on: root)
        addIFBDew(on: root)
        addIFBGrass(on: root)
        addIFBButterfly(on: root)
        addIFBStone(on: root)
        addIFBSoil(on: root)
        addIFBCloth(on: root)
        addIFBBase(on: root)
        addIFBShadow(on: root)
        polishSoftBootPaddockMossCrestMaterials(on: root)
    }

    private static func addIFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootPaddockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFBStems(on root: SCNNode) {
        if root.childNode(withName: "htIFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootPaddockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootPaddockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFBBees(on root: SCNNode) {
        if root.childNode(withName: "htIFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootPaddockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFBDew(on root: SCNNode) {
        if root.childNode(withName: "htIFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootPaddockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootPaddockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootPaddockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFBStone(on root: SCNNode) {
        if root.childNode(withName: "htIFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootPaddockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootPaddockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootPaddockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFBBase(on root: SCNNode) {
        if root.childNode(withName: "htIFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootPaddockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootPaddockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootPaddockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftDipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbiBlooms(on: root)
        addBbiStems(on: root)
        addBbiLeaves(on: root)
        addBbiBees(on: root)
        addBbiDew(on: root)
        addBbiGrass(on: root)
        addBbiButterfly(on: root)
        addBbiStone(on: root)
        addBbiSoil(on: root)
        addBbiCloth(on: root)
        addBbiBase(on: root)
        addBbiShadow(on: root)
        polishSoftDipMossCrestMaterials(on: root)
    }

    private static func addBbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbiStems(on root: SCNNode) {
        if root.childNode(withName: "htBbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbiBees(on root: SCNNode) {
        if root.childNode(withName: "htBbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbiDew(on root: SCNNode) {
        if root.childNode(withName: "htBbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbiStone(on root: SCNNode) {
        if root.childNode(withName: "htBbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbiBase(on root: SCNNode) {
        if root.childNode(withName: "htBbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

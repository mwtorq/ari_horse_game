import SceneKit
import UIKit

/// Soft HT SoftBlackTruffleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackTruffleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBtrBlooms(on: root)
        addBtrStems(on: root)
        addBtrLeaves(on: root)
        addBtrBees(on: root)
        addBtrDew(on: root)
        addBtrGrass(on: root)
        addBtrButterfly(on: root)
        addBtrStone(on: root)
        addBtrSoil(on: root)
        addBtrCloth(on: root)
        addBtrBase(on: root)
        addBtrShadow(on: root)
        polishSoftBlackTruffleCrestMaterials(on: root)
    }

    private static func addBtrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackTruffleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtrStems(on root: SCNNode) {
        if root.childNode(withName: "htBtrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackTruffleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackTruffleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtrBees(on root: SCNNode) {
        if root.childNode(withName: "htBtrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackTruffleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtrDew(on root: SCNNode) {
        if root.childNode(withName: "htBtrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackTruffleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtrGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackTruffleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackTruffleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtrStone(on root: SCNNode) {
        if root.childNode(withName: "htBtrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackTruffleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtrSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackTruffleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtrCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackTruffleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtrBase(on root: SCNNode) {
        if root.childNode(withName: "htBtrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackTruffleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtrShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackTruffleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackTruffleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

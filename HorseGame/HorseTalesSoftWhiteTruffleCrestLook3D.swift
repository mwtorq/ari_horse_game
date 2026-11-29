import SceneKit
import UIKit

/// Soft HT SoftWhiteTruffleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiteTruffleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWtrBlooms(on: root)
        addWtrStems(on: root)
        addWtrLeaves(on: root)
        addWtrBees(on: root)
        addWtrDew(on: root)
        addWtrGrass(on: root)
        addWtrButterfly(on: root)
        addWtrStone(on: root)
        addWtrSoil(on: root)
        addWtrCloth(on: root)
        addWtrBase(on: root)
        addWtrShadow(on: root)
        polishSoftWhiteTruffleCrestMaterials(on: root)
    }

    private static func addWtrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWtrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiteTruffleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtrStems(on root: SCNNode) {
        if root.childNode(withName: "htWtrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiteTruffleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWtrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWtrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiteTruffleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWtrBees(on root: SCNNode) {
        if root.childNode(withName: "htWtrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiteTruffleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtrDew(on root: SCNNode) {
        if root.childNode(withName: "htWtrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiteTruffleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWtrGrass(on root: SCNNode) {
        if root.childNode(withName: "htWtrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiteTruffleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWtrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWtrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiteTruffleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWtrStone(on root: SCNNode) {
        if root.childNode(withName: "htWtrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiteTruffleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWtrSoil(on root: SCNNode) {
        if root.childNode(withName: "htWtrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiteTruffleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWtrCloth(on root: SCNNode) {
        if root.childNode(withName: "htWtrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiteTruffleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWtrBase(on root: SCNNode) {
        if root.childNode(withName: "htWtrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiteTruffleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWtrShadow(on root: SCNNode) {
        if root.childNode(withName: "htWtrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWtrShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhiteTruffleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiteTruffleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

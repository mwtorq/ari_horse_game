import SceneKit
import UIKit

/// Soft HT SoftSummerTruffleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummerTruffleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSuqBlooms(on: root)
        addSuqStems(on: root)
        addSuqLeaves(on: root)
        addSuqBees(on: root)
        addSuqDew(on: root)
        addSuqGrass(on: root)
        addSuqButterfly(on: root)
        addSuqStone(on: root)
        addSuqSoil(on: root)
        addSuqCloth(on: root)
        addSuqBase(on: root)
        addSuqShadow(on: root)
        polishSoftSummerTruffleCrestMaterials(on: root)
    }

    private static func addSuqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSuqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummerTruffleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuqStems(on root: SCNNode) {
        if root.childNode(withName: "htSuqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummerTruffleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSuqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSuqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummerTruffleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSuqBees(on root: SCNNode) {
        if root.childNode(withName: "htSuqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummerTruffleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuqDew(on root: SCNNode) {
        if root.childNode(withName: "htSuqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummerTruffleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSuqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSuqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummerTruffleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSuqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSuqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummerTruffleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuqStone(on root: SCNNode) {
        if root.childNode(withName: "htSuqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummerTruffleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSuqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSuqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerTruffleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSuqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerTruffleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuqBase(on root: SCNNode) {
        if root.childNode(withName: "htSuqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerTruffleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSuqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerTruffleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummerTruffleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

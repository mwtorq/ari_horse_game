import SceneKit
import UIKit

/// Soft HT SoftSummerSavoryCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummerSavoryCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSswBlooms(on: root)
        addSswStems(on: root)
        addSswLeaves(on: root)
        addSswBees(on: root)
        addSswDew(on: root)
        addSswGrass(on: root)
        addSswButterfly(on: root)
        addSswStone(on: root)
        addSswSoil(on: root)
        addSswCloth(on: root)
        addSswBase(on: root)
        addSswShadow(on: root)
        polishSoftSummerSavoryCrestMaterials(on: root)
    }

    private static func addSswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummerSavoryCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSswStems(on root: SCNNode) {
        if root.childNode(withName: "htSswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummerSavoryCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummerSavoryCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSswBees(on root: SCNNode) {
        if root.childNode(withName: "htSswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummerSavoryCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSswDew(on root: SCNNode) {
        if root.childNode(withName: "htSswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummerSavoryCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSswGrass(on root: SCNNode) {
        if root.childNode(withName: "htSswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummerSavoryCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummerSavoryCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSswStone(on root: SCNNode) {
        if root.childNode(withName: "htSswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummerSavoryCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSswSoil(on root: SCNNode) {
        if root.childNode(withName: "htSswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSswCloth(on root: SCNNode) {
        if root.childNode(withName: "htSswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSswBase(on root: SCNNode) {
        if root.childNode(withName: "htSswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSswShadow(on root: SCNNode) {
        if root.childNode(withName: "htSswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSswShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSummerSavoryCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummerSavoryCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

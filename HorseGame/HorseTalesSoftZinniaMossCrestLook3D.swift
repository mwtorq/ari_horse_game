import SceneKit
import UIKit

/// Soft HT SoftZinniaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZinniaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJcqBlooms(on: root)
        addJcqStems(on: root)
        addJcqLeaves(on: root)
        addJcqBees(on: root)
        addJcqDew(on: root)
        addJcqGrass(on: root)
        addJcqButterfly(on: root)
        addJcqStone(on: root)
        addJcqSoil(on: root)
        addJcqCloth(on: root)
        addJcqBase(on: root)
        addJcqShadow(on: root)
        polishSoftZinniaMossCrestMaterials(on: root)
    }

    private static func addJcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softZinniaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJcqStems(on root: SCNNode) {
        if root.childNode(withName: "htJcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softZinniaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softZinniaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJcqBees(on root: SCNNode) {
        if root.childNode(withName: "htJcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softZinniaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJcqDew(on root: SCNNode) {
        if root.childNode(withName: "htJcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softZinniaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htJcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softZinniaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softZinniaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJcqStone(on root: SCNNode) {
        if root.childNode(withName: "htJcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softZinniaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htJcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softZinniaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htJcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softZinniaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJcqBase(on root: SCNNode) {
        if root.childNode(withName: "htJcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softZinniaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htJcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJcqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softZinniaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZinniaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

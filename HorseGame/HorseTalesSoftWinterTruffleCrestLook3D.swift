import SceneKit
import UIKit

/// Soft HT SoftWinterTruffleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWinterTruffleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWioBlooms(on: root)
        addWioStems(on: root)
        addWioLeaves(on: root)
        addWioBees(on: root)
        addWioDew(on: root)
        addWioGrass(on: root)
        addWioButterfly(on: root)
        addWioStone(on: root)
        addWioSoil(on: root)
        addWioCloth(on: root)
        addWioBase(on: root)
        addWioShadow(on: root)
        polishSoftWinterTruffleCrestMaterials(on: root)
    }

    private static func addWioBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWioBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWinterTruffleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWioStems(on root: SCNNode) {
        if root.childNode(withName: "htWioStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWinterTruffleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWioLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWioLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWinterTruffleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWioBees(on root: SCNNode) {
        if root.childNode(withName: "htWioBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWinterTruffleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWioDew(on root: SCNNode) {
        if root.childNode(withName: "htWioDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWinterTruffleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWioGrass(on root: SCNNode) {
        if root.childNode(withName: "htWioGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWinterTruffleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWioButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWioButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWinterTruffleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWioStone(on root: SCNNode) {
        if root.childNode(withName: "htWioStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWinterTruffleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWioSoil(on root: SCNNode) {
        if root.childNode(withName: "htWioSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterTruffleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWioCloth(on root: SCNNode) {
        if root.childNode(withName: "htWioCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterTruffleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWioBase(on root: SCNNode) {
        if root.childNode(withName: "htWioBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterTruffleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWioShadow(on root: SCNNode) {
        if root.childNode(withName: "htWioShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWioShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWinterTruffleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWinterTruffleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

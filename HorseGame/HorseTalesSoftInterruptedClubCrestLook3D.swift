import SceneKit
import UIKit

/// Soft HT SoftInterruptedClubCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInterruptedClubCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWanBlooms(on: root)
        addWanStems(on: root)
        addWanLeaves(on: root)
        addWanBees(on: root)
        addWanDew(on: root)
        addWanGrass(on: root)
        addWanButterfly(on: root)
        addWanStone(on: root)
        addWanSoil(on: root)
        addWanCloth(on: root)
        addWanBase(on: root)
        addWanShadow(on: root)
        polishSoftInterruptedClubCrestMaterials(on: root)
    }

    private static func addWanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softInterruptedClubCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWanStems(on root: SCNNode) {
        if root.childNode(withName: "htWanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softInterruptedClubCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softInterruptedClubCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWanBees(on root: SCNNode) {
        if root.childNode(withName: "htWanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softInterruptedClubCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWanDew(on root: SCNNode) {
        if root.childNode(withName: "htWanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softInterruptedClubCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWanGrass(on root: SCNNode) {
        if root.childNode(withName: "htWanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softInterruptedClubCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softInterruptedClubCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWanStone(on root: SCNNode) {
        if root.childNode(withName: "htWanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softInterruptedClubCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWanSoil(on root: SCNNode) {
        if root.childNode(withName: "htWanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInterruptedClubCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWanCloth(on root: SCNNode) {
        if root.childNode(withName: "htWanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInterruptedClubCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWanBase(on root: SCNNode) {
        if root.childNode(withName: "htWanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInterruptedClubCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWanShadow(on root: SCNNode) {
        if root.childNode(withName: "htWanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWanShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInterruptedClubCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInterruptedClubCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

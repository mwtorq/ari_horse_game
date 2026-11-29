import SceneKit
import UIKit

/// Soft HT SoftPasillaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasillaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPatBlooms(on: root)
        addPatStems(on: root)
        addPatLeaves(on: root)
        addPatBees(on: root)
        addPatDew(on: root)
        addPatGrass(on: root)
        addPatButterfly(on: root)
        addPatStone(on: root)
        addPatSoil(on: root)
        addPatCloth(on: root)
        addPatBase(on: root)
        addPatShadow(on: root)
        polishSoftPasillaCrestMaterials(on: root)
    }

    private static func addPatBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPatBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasillaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPatStems(on root: SCNNode) {
        if root.childNode(withName: "htPatStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasillaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPatLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPatLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasillaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPatBees(on root: SCNNode) {
        if root.childNode(withName: "htPatBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasillaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPatDew(on root: SCNNode) {
        if root.childNode(withName: "htPatDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasillaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPatGrass(on root: SCNNode) {
        if root.childNode(withName: "htPatGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasillaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPatButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPatButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasillaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPatStone(on root: SCNNode) {
        if root.childNode(withName: "htPatStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasillaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPatSoil(on root: SCNNode) {
        if root.childNode(withName: "htPatSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasillaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPatCloth(on root: SCNNode) {
        if root.childNode(withName: "htPatCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasillaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPatBase(on root: SCNNode) {
        if root.childNode(withName: "htPatBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasillaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPatShadow(on root: SCNNode) {
        if root.childNode(withName: "htPatShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPatShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPasillaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasillaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

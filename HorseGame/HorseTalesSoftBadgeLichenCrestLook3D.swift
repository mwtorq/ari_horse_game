import SceneKit
import UIKit

/// Soft HT SoftBadgeLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBadBlooms(on: root)
        addBadStems(on: root)
        addBadLeaves(on: root)
        addBadBees(on: root)
        addBadDew(on: root)
        addBadGrass(on: root)
        addBadButterfly(on: root)
        addBadStone(on: root)
        addBadSoil(on: root)
        addBadCloth(on: root)
        addBadBase(on: root)
        addBadShadow(on: root)
        polishSoftBadgeLichenCrestMaterials(on: root)
    }

    private static func addBadBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBadBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBadStems(on root: SCNNode) {
        if root.childNode(withName: "htBadStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBadLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBadLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBadBees(on root: SCNNode) {
        if root.childNode(withName: "htBadBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBadDew(on root: SCNNode) {
        if root.childNode(withName: "htBadDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBadGrass(on root: SCNNode) {
        if root.childNode(withName: "htBadGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBadButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBadButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBadStone(on root: SCNNode) {
        if root.childNode(withName: "htBadStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBadSoil(on root: SCNNode) {
        if root.childNode(withName: "htBadSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBadCloth(on root: SCNNode) {
        if root.childNode(withName: "htBadCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBadBase(on root: SCNNode) {
        if root.childNode(withName: "htBadBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBadShadow(on root: SCNNode) {
        if root.childNode(withName: "htBadShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBadShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBadgeLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftBullseyeLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBullseyeLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBumBlooms(on: root)
        addBumStems(on: root)
        addBumLeaves(on: root)
        addBumBees(on: root)
        addBumDew(on: root)
        addBumGrass(on: root)
        addBumButterfly(on: root)
        addBumStone(on: root)
        addBumSoil(on: root)
        addBumCloth(on: root)
        addBumBase(on: root)
        addBumShadow(on: root)
        polishSoftBullseyeLichenCrestMaterials(on: root)
    }

    private static func addBumBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBumBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBullseyeLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBumStems(on root: SCNNode) {
        if root.childNode(withName: "htBumStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBullseyeLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBumLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBumLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBullseyeLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBumBees(on root: SCNNode) {
        if root.childNode(withName: "htBumBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBullseyeLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBumDew(on root: SCNNode) {
        if root.childNode(withName: "htBumDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBullseyeLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBumGrass(on root: SCNNode) {
        if root.childNode(withName: "htBumGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBullseyeLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBumButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBumButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBullseyeLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBumStone(on root: SCNNode) {
        if root.childNode(withName: "htBumStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBullseyeLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBumSoil(on root: SCNNode) {
        if root.childNode(withName: "htBumSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullseyeLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBumCloth(on root: SCNNode) {
        if root.childNode(withName: "htBumCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullseyeLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBumBase(on root: SCNNode) {
        if root.childNode(withName: "htBumBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullseyeLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBumShadow(on root: SCNNode) {
        if root.childNode(withName: "htBumShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBumShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullseyeLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBullseyeLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftBetadineHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBetadineHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBEBlooms(on: root)
        addFBEStems(on: root)
        addFBELeaves(on: root)
        addFBEBees(on: root)
        addFBEDew(on: root)
        addFBEGrass(on: root)
        addFBEButterfly(on: root)
        addFBEStone(on: root)
        addFBESoil(on: root)
        addFBECloth(on: root)
        addFBEBase(on: root)
        addFBEShadow(on: root)
        polishSoftBetadineHoofMossCrestMaterials(on: root)
    }

    private static func addFBEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBetadineHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBEStems(on root: SCNNode) {
        if root.childNode(withName: "htFBEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBetadineHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBetadineHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBEBees(on root: SCNNode) {
        if root.childNode(withName: "htFBEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBetadineHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBEDew(on root: SCNNode) {
        if root.childNode(withName: "htFBEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBetadineHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBetadineHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBetadineHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBEStone(on root: SCNNode) {
        if root.childNode(withName: "htFBEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBetadineHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBESoil(on root: SCNNode) {
        if root.childNode(withName: "htFBESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBetadineHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBECloth(on root: SCNNode) {
        if root.childNode(withName: "htFBECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBetadineHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBEBase(on root: SCNNode) {
        if root.childNode(withName: "htFBEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBetadineHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBetadineHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBetadineHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

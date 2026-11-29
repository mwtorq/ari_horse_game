import SceneKit
import UIKit

/// Soft HT SoftReinsSplitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsSplitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJEBlooms(on: root)
        addFJEStems(on: root)
        addFJELeaves(on: root)
        addFJEBees(on: root)
        addFJEDew(on: root)
        addFJEGrass(on: root)
        addFJEButterfly(on: root)
        addFJEStone(on: root)
        addFJESoil(on: root)
        addFJECloth(on: root)
        addFJEBase(on: root)
        addFJEShadow(on: root)
        polishSoftReinsSplitMossCrestMaterials(on: root)
    }

    private static func addFJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsSplitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJEStems(on root: SCNNode) {
        if root.childNode(withName: "htFJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsSplitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsSplitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJEBees(on root: SCNNode) {
        if root.childNode(withName: "htFJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsSplitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJEDew(on root: SCNNode) {
        if root.childNode(withName: "htFJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsSplitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsSplitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsSplitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJEStone(on root: SCNNode) {
        if root.childNode(withName: "htFJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsSplitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJESoil(on root: SCNNode) {
        if root.childNode(withName: "htFJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinsSplitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJECloth(on root: SCNNode) {
        if root.childNode(withName: "htFJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinsSplitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJEBase(on root: SCNNode) {
        if root.childNode(withName: "htFJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinsSplitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinsSplitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsSplitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

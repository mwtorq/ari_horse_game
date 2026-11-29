import SceneKit
import UIKit

/// Soft HT SoftDMSOGelHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDMSOGelHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDEBlooms(on: root)
        addFDEStems(on: root)
        addFDELeaves(on: root)
        addFDEBees(on: root)
        addFDEDew(on: root)
        addFDEGrass(on: root)
        addFDEButterfly(on: root)
        addFDEStone(on: root)
        addFDESoil(on: root)
        addFDECloth(on: root)
        addFDEBase(on: root)
        addFDEShadow(on: root)
        polishSoftDMSOGelHoofMossCrestMaterials(on: root)
    }

    private static func addFDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDMSOGelHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDEStems(on root: SCNNode) {
        if root.childNode(withName: "htFDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDMSOGelHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDMSOGelHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDEBees(on root: SCNNode) {
        if root.childNode(withName: "htFDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDMSOGelHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDEDew(on root: SCNNode) {
        if root.childNode(withName: "htFDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDMSOGelHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDMSOGelHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDMSOGelHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDEStone(on root: SCNNode) {
        if root.childNode(withName: "htFDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDMSOGelHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDESoil(on root: SCNNode) {
        if root.childNode(withName: "htFDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDMSOGelHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDECloth(on root: SCNNode) {
        if root.childNode(withName: "htFDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDMSOGelHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDEBase(on root: SCNNode) {
        if root.childNode(withName: "htFDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDMSOGelHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDMSOGelHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDMSOGelHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

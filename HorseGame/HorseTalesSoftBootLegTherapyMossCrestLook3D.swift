import SceneKit
import UIKit

/// Soft HT SoftBootLegTherapyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegTherapyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTEBlooms(on: root)
        addHTEStems(on: root)
        addHTELeaves(on: root)
        addHTEBees(on: root)
        addHTEDew(on: root)
        addHTEGrass(on: root)
        addHTEButterfly(on: root)
        addHTEStone(on: root)
        addHTESoil(on: root)
        addHTECloth(on: root)
        addHTEBase(on: root)
        addHTEShadow(on: root)
        polishSoftBootLegTherapyMossCrestMaterials(on: root)
    }

    private static func addHTEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegTherapyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTEStems(on root: SCNNode) {
        if root.childNode(withName: "htHTEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegTherapyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegTherapyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTEBees(on root: SCNNode) {
        if root.childNode(withName: "htHTEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegTherapyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTEDew(on root: SCNNode) {
        if root.childNode(withName: "htHTEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegTherapyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegTherapyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegTherapyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTEStone(on root: SCNNode) {
        if root.childNode(withName: "htHTEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegTherapyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTESoil(on root: SCNNode) {
        if root.childNode(withName: "htHTESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegTherapyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTECloth(on root: SCNNode) {
        if root.childNode(withName: "htHTECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegTherapyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTEBase(on root: SCNNode) {
        if root.childNode(withName: "htHTEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegTherapyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBootLegTherapyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegTherapyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

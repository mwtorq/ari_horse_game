import SceneKit
import UIKit

/// Soft HT SoftCompressionFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompressionFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSEBlooms(on: root)
        addCSEStems(on: root)
        addCSELeaves(on: root)
        addCSEBees(on: root)
        addCSEDew(on: root)
        addCSEGrass(on: root)
        addCSEButterfly(on: root)
        addCSEStone(on: root)
        addCSESoil(on: root)
        addCSECloth(on: root)
        addCSEBase(on: root)
        addCSEShadow(on: root)
        polishSoftCompressionFittingMossCrestMaterials(on: root)
    }

    private static func addCSEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompressionFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSEStems(on root: SCNNode) {
        if root.childNode(withName: "htCSEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompressionFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompressionFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSEBees(on root: SCNNode) {
        if root.childNode(withName: "htCSEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompressionFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSEDew(on root: SCNNode) {
        if root.childNode(withName: "htCSEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompressionFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompressionFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompressionFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSEStone(on root: SCNNode) {
        if root.childNode(withName: "htCSEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompressionFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSESoil(on root: SCNNode) {
        if root.childNode(withName: "htCSESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCompressionFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSECloth(on root: SCNNode) {
        if root.childNode(withName: "htCSECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCompressionFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSEBase(on root: SCNNode) {
        if root.childNode(withName: "htCSEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCompressionFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCompressionFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompressionFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

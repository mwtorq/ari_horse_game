import SceneKit
import UIKit

/// Soft HT SoftPaintCanOpenerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintCanOpenerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIEBlooms(on: root)
        addDIEStems(on: root)
        addDIELeaves(on: root)
        addDIEBees(on: root)
        addDIEDew(on: root)
        addDIEGrass(on: root)
        addDIEButterfly(on: root)
        addDIEStone(on: root)
        addDIESoil(on: root)
        addDIECloth(on: root)
        addDIEBase(on: root)
        addDIEShadow(on: root)
        polishSoftPaintCanOpenerMossCrestMaterials(on: root)
    }

    private static func addDIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintCanOpenerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIEStems(on root: SCNNode) {
        if root.childNode(withName: "htDIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintCanOpenerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintCanOpenerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIEBees(on root: SCNNode) {
        if root.childNode(withName: "htDIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintCanOpenerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIEDew(on root: SCNNode) {
        if root.childNode(withName: "htDIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintCanOpenerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintCanOpenerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintCanOpenerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIEStone(on root: SCNNode) {
        if root.childNode(withName: "htDIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintCanOpenerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIESoil(on root: SCNNode) {
        if root.childNode(withName: "htDIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPaintCanOpenerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIECloth(on root: SCNNode) {
        if root.childNode(withName: "htDIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPaintCanOpenerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIEBase(on root: SCNNode) {
        if root.childNode(withName: "htDIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPaintCanOpenerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPaintCanOpenerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintCanOpenerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

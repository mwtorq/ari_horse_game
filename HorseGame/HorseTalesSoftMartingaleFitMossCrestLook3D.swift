import SceneKit
import UIKit

/// Soft HT SoftMartingaleFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYEBlooms(on: root)
        addHYEStems(on: root)
        addHYELeaves(on: root)
        addHYEBees(on: root)
        addHYEDew(on: root)
        addHYEGrass(on: root)
        addHYEButterfly(on: root)
        addHYEStone(on: root)
        addHYESoil(on: root)
        addHYECloth(on: root)
        addHYEBase(on: root)
        addHYEShadow(on: root)
        polishSoftMartingaleFitMossCrestMaterials(on: root)
    }

    private static func addHYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYEStems(on root: SCNNode) {
        if root.childNode(withName: "htHYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYEBees(on root: SCNNode) {
        if root.childNode(withName: "htHYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYEDew(on root: SCNNode) {
        if root.childNode(withName: "htHYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYEStone(on root: SCNNode) {
        if root.childNode(withName: "htHYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYESoil(on root: SCNNode) {
        if root.childNode(withName: "htHYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYECloth(on root: SCNNode) {
        if root.childNode(withName: "htHYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYEBase(on root: SCNNode) {
        if root.childNode(withName: "htHYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

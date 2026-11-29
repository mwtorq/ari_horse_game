import SceneKit
import UIKit

/// Soft HT SoftRiserHalfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiserHalfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUEBlooms(on: root)
        addBUEStems(on: root)
        addBUELeaves(on: root)
        addBUEBees(on: root)
        addBUEDew(on: root)
        addBUEGrass(on: root)
        addBUEButterfly(on: root)
        addBUEStone(on: root)
        addBUESoil(on: root)
        addBUECloth(on: root)
        addBUEBase(on: root)
        addBUEShadow(on: root)
        polishSoftRiserHalfMossCrestMaterials(on: root)
    }

    private static func addBUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiserHalfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUEStems(on root: SCNNode) {
        if root.childNode(withName: "htBUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiserHalfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiserHalfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUEBees(on root: SCNNode) {
        if root.childNode(withName: "htBUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiserHalfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUEDew(on root: SCNNode) {
        if root.childNode(withName: "htBUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiserHalfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiserHalfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiserHalfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUEStone(on root: SCNNode) {
        if root.childNode(withName: "htBUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiserHalfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUESoil(on root: SCNNode) {
        if root.childNode(withName: "htBUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRiserHalfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUECloth(on root: SCNNode) {
        if root.childNode(withName: "htBUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRiserHalfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUEBase(on root: SCNNode) {
        if root.childNode(withName: "htBUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRiserHalfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRiserHalfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiserHalfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

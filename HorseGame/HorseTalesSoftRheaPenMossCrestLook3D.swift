import SceneKit
import UIKit

/// Soft HT SoftRheaPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRheaPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOEBlooms(on: root)
        addBOEStems(on: root)
        addBOELeaves(on: root)
        addBOEBees(on: root)
        addBOEDew(on: root)
        addBOEGrass(on: root)
        addBOEButterfly(on: root)
        addBOEStone(on: root)
        addBOESoil(on: root)
        addBOECloth(on: root)
        addBOEBase(on: root)
        addBOEShadow(on: root)
        polishSoftRheaPenMossCrestMaterials(on: root)
    }

    private static func addBOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRheaPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOEStems(on root: SCNNode) {
        if root.childNode(withName: "htBOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRheaPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRheaPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOEBees(on root: SCNNode) {
        if root.childNode(withName: "htBOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRheaPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOEDew(on root: SCNNode) {
        if root.childNode(withName: "htBOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRheaPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRheaPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRheaPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOEStone(on root: SCNNode) {
        if root.childNode(withName: "htBOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRheaPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOESoil(on root: SCNNode) {
        if root.childNode(withName: "htBOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRheaPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOECloth(on root: SCNNode) {
        if root.childNode(withName: "htBOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRheaPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOEBase(on root: SCNNode) {
        if root.childNode(withName: "htBOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRheaPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRheaPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRheaPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

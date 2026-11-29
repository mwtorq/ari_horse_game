import SceneKit
import UIKit

/// Soft HT SoftMartingalePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingalePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVEBlooms(on: root)
        addBVEStems(on: root)
        addBVELeaves(on: root)
        addBVEBees(on: root)
        addBVEDew(on: root)
        addBVEGrass(on: root)
        addBVEButterfly(on: root)
        addBVEStone(on: root)
        addBVESoil(on: root)
        addBVECloth(on: root)
        addBVEBase(on: root)
        addBVEShadow(on: root)
        polishSoftMartingalePadMossCrestMaterials(on: root)
    }

    private static func addBVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingalePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVEStems(on root: SCNNode) {
        if root.childNode(withName: "htBVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingalePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingalePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVEBees(on root: SCNNode) {
        if root.childNode(withName: "htBVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingalePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVEDew(on root: SCNNode) {
        if root.childNode(withName: "htBVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingalePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingalePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingalePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVEStone(on root: SCNNode) {
        if root.childNode(withName: "htBVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingalePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVESoil(on root: SCNNode) {
        if root.childNode(withName: "htBVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingalePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVECloth(on root: SCNNode) {
        if root.childNode(withName: "htBVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingalePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVEBase(on root: SCNNode) {
        if root.childNode(withName: "htBVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingalePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingalePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingalePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

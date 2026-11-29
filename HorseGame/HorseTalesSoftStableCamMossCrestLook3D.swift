import SceneKit
import UIKit

/// Soft HT SoftStableCamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableCamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSEBlooms(on: root)
        addGSEStems(on: root)
        addGSELeaves(on: root)
        addGSEBees(on: root)
        addGSEDew(on: root)
        addGSEGrass(on: root)
        addGSEButterfly(on: root)
        addGSEStone(on: root)
        addGSESoil(on: root)
        addGSECloth(on: root)
        addGSEBase(on: root)
        addGSEShadow(on: root)
        polishSoftStableCamMossCrestMaterials(on: root)
    }

    private static func addGSEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableCamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSEStems(on root: SCNNode) {
        if root.childNode(withName: "htGSEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableCamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableCamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSEBees(on root: SCNNode) {
        if root.childNode(withName: "htGSEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableCamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSEDew(on root: SCNNode) {
        if root.childNode(withName: "htGSEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableCamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableCamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableCamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSEStone(on root: SCNNode) {
        if root.childNode(withName: "htGSEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableCamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSESoil(on root: SCNNode) {
        if root.childNode(withName: "htGSESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableCamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSECloth(on root: SCNNode) {
        if root.childNode(withName: "htGSECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableCamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSEBase(on root: SCNNode) {
        if root.childNode(withName: "htGSEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableCamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableCamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableCamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

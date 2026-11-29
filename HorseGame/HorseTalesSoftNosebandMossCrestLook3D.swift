import SceneKit
import UIKit

/// Soft HT SoftNosebandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNosebandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWEBlooms(on: root)
        addAWEStems(on: root)
        addAWELeaves(on: root)
        addAWEBees(on: root)
        addAWEDew(on: root)
        addAWEGrass(on: root)
        addAWEButterfly(on: root)
        addAWEStone(on: root)
        addAWESoil(on: root)
        addAWECloth(on: root)
        addAWEBase(on: root)
        addAWEShadow(on: root)
        polishSoftNosebandMossCrestMaterials(on: root)
    }

    private static func addAWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNosebandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWEStems(on root: SCNNode) {
        if root.childNode(withName: "htAWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNosebandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNosebandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWEBees(on root: SCNNode) {
        if root.childNode(withName: "htAWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNosebandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWEDew(on root: SCNNode) {
        if root.childNode(withName: "htAWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNosebandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNosebandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNosebandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWEStone(on root: SCNNode) {
        if root.childNode(withName: "htAWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNosebandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWESoil(on root: SCNNode) {
        if root.childNode(withName: "htAWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNosebandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWECloth(on root: SCNNode) {
        if root.childNode(withName: "htAWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNosebandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWEBase(on root: SCNNode) {
        if root.childNode(withName: "htAWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNosebandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNosebandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNosebandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

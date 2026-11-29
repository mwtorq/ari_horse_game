import SceneKit
import UIKit

/// Soft HT SoftEdgePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKEBlooms(on: root)
        addKKEStems(on: root)
        addKKELeaves(on: root)
        addKKEBees(on: root)
        addKKEDew(on: root)
        addKKEGrass(on: root)
        addKKEButterfly(on: root)
        addKKEStone(on: root)
        addKKESoil(on: root)
        addKKECloth(on: root)
        addKKEBase(on: root)
        addKKEShadow(on: root)
        polishSoftEdgePegBarnMossCrestMaterials(on: root)
    }

    private static func addKKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKEStems(on root: SCNNode) {
        if root.childNode(withName: "htKKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKEBees(on root: SCNNode) {
        if root.childNode(withName: "htKKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKEDew(on root: SCNNode) {
        if root.childNode(withName: "htKKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKEStone(on root: SCNNode) {
        if root.childNode(withName: "htKKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKESoil(on root: SCNNode) {
        if root.childNode(withName: "htKKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKECloth(on root: SCNNode) {
        if root.childNode(withName: "htKKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKEBase(on root: SCNNode) {
        if root.childNode(withName: "htKKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEdgePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftTubeClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRUBlooms(on: root)
        addJRUStems(on: root)
        addJRULeaves(on: root)
        addJRUBees(on: root)
        addJRUDew(on: root)
        addJRUGrass(on: root)
        addJRUButterfly(on: root)
        addJRUStone(on: root)
        addJRUSoil(on: root)
        addJRUCloth(on: root)
        addJRUBase(on: root)
        addJRUShadow(on: root)
        polishSoftTubeClockBarnMossCrestMaterials(on: root)
    }

    private static func addJRUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRUStems(on root: SCNNode) {
        if root.childNode(withName: "htJRUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRUBees(on root: SCNNode) {
        if root.childNode(withName: "htJRUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRUDew(on root: SCNNode) {
        if root.childNode(withName: "htJRUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRUStone(on root: SCNNode) {
        if root.childNode(withName: "htJRUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRUBase(on root: SCNNode) {
        if root.childNode(withName: "htJRUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTubeClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

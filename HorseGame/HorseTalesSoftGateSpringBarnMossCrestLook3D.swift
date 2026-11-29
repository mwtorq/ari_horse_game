import SceneKit
import UIKit

/// Soft HT SoftGateSpringBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGateSpringBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXUBlooms(on: root)
        addFXUStems(on: root)
        addFXULeaves(on: root)
        addFXUBees(on: root)
        addFXUDew(on: root)
        addFXUGrass(on: root)
        addFXUButterfly(on: root)
        addFXUStone(on: root)
        addFXUSoil(on: root)
        addFXUCloth(on: root)
        addFXUBase(on: root)
        addFXUShadow(on: root)
        polishSoftGateSpringBarnMossCrestMaterials(on: root)
    }

    private static func addFXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGateSpringBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXUStems(on root: SCNNode) {
        if root.childNode(withName: "htFXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGateSpringBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGateSpringBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXUBees(on root: SCNNode) {
        if root.childNode(withName: "htFXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGateSpringBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXUDew(on root: SCNNode) {
        if root.childNode(withName: "htFXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGateSpringBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGateSpringBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGateSpringBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXUStone(on root: SCNNode) {
        if root.childNode(withName: "htFXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGateSpringBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGateSpringBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGateSpringBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXUBase(on root: SCNNode) {
        if root.childNode(withName: "htFXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGateSpringBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGateSpringBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGateSpringBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

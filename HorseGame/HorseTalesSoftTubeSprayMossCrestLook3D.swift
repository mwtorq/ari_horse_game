import SceneKit
import UIKit

/// Soft HT SoftTubeSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRMBlooms(on: root)
        addJRMStems(on: root)
        addJRMLeaves(on: root)
        addJRMBees(on: root)
        addJRMDew(on: root)
        addJRMGrass(on: root)
        addJRMButterfly(on: root)
        addJRMStone(on: root)
        addJRMSoil(on: root)
        addJRMCloth(on: root)
        addJRMBase(on: root)
        addJRMShadow(on: root)
        polishSoftTubeSprayMossCrestMaterials(on: root)
    }

    private static func addJRMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRMStems(on root: SCNNode) {
        if root.childNode(withName: "htJRMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRMBees(on root: SCNNode) {
        if root.childNode(withName: "htJRMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRMDew(on root: SCNNode) {
        if root.childNode(withName: "htJRMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRMStone(on root: SCNNode) {
        if root.childNode(withName: "htJRMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubeSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubeSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRMBase(on root: SCNNode) {
        if root.childNode(withName: "htJRMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubeSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubeSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

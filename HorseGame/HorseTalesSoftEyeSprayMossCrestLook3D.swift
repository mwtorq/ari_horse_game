import SceneKit
import UIKit

/// Soft HT SoftEyeSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFABlooms(on: root)
        addKFAStems(on: root)
        addKFALeaves(on: root)
        addKFABees(on: root)
        addKFADew(on: root)
        addKFAGrass(on: root)
        addKFAButterfly(on: root)
        addKFAStone(on: root)
        addKFASoil(on: root)
        addKFACloth(on: root)
        addKFABase(on: root)
        addKFAShadow(on: root)
        polishSoftEyeSprayMossCrestMaterials(on: root)
    }

    private static func addKFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFAStems(on root: SCNNode) {
        if root.childNode(withName: "htKFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFABees(on root: SCNNode) {
        if root.childNode(withName: "htKFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFADew(on root: SCNNode) {
        if root.childNode(withName: "htKFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFAStone(on root: SCNNode) {
        if root.childNode(withName: "htKFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFASoil(on root: SCNNode) {
        if root.childNode(withName: "htKFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFACloth(on root: SCNNode) {
        if root.childNode(withName: "htKFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFABase(on root: SCNNode) {
        if root.childNode(withName: "htKFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

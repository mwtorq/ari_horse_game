import SceneKit
import UIKit

/// Soft HT SoftBreechesBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLCBlooms(on: root)
        addFLCStems(on: root)
        addFLCLeaves(on: root)
        addFLCBees(on: root)
        addFLCDew(on: root)
        addFLCGrass(on: root)
        addFLCButterfly(on: root)
        addFLCStone(on: root)
        addFLCSoil(on: root)
        addFLCCloth(on: root)
        addFLCBase(on: root)
        addFLCShadow(on: root)
        polishSoftBreechesBarnMossCrestMaterials(on: root)
    }

    private static func addFLCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLCStems(on root: SCNNode) {
        if root.childNode(withName: "htFLCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLCBees(on root: SCNNode) {
        if root.childNode(withName: "htFLCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLCDew(on root: SCNNode) {
        if root.childNode(withName: "htFLCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLCStone(on root: SCNNode) {
        if root.childNode(withName: "htFLCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLCBase(on root: SCNNode) {
        if root.childNode(withName: "htFLCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

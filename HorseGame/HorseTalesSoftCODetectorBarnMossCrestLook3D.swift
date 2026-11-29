import SceneKit
import UIKit

/// Soft HT SoftCODetectorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCODetectorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWOBlooms(on: root)
        addFWOStems(on: root)
        addFWOLeaves(on: root)
        addFWOBees(on: root)
        addFWODew(on: root)
        addFWOGrass(on: root)
        addFWOButterfly(on: root)
        addFWOStone(on: root)
        addFWOSoil(on: root)
        addFWOCloth(on: root)
        addFWOBase(on: root)
        addFWOShadow(on: root)
        polishSoftCODetectorBarnMossCrestMaterials(on: root)
    }

    private static func addFWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCODetectorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWOStems(on root: SCNNode) {
        if root.childNode(withName: "htFWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCODetectorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCODetectorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWOBees(on root: SCNNode) {
        if root.childNode(withName: "htFWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCODetectorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWODew(on root: SCNNode) {
        if root.childNode(withName: "htFWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCODetectorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCODetectorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCODetectorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWOStone(on root: SCNNode) {
        if root.childNode(withName: "htFWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCODetectorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCODetectorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCODetectorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWOBase(on root: SCNNode) {
        if root.childNode(withName: "htFWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCODetectorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCODetectorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCODetectorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

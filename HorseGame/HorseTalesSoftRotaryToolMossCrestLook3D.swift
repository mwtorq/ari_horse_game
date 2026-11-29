import SceneKit
import UIKit

/// Soft HT SoftRotaryToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRotaryToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVEBlooms(on: root)
        addCVEStems(on: root)
        addCVELeaves(on: root)
        addCVEBees(on: root)
        addCVEDew(on: root)
        addCVEGrass(on: root)
        addCVEButterfly(on: root)
        addCVEStone(on: root)
        addCVESoil(on: root)
        addCVECloth(on: root)
        addCVEBase(on: root)
        addCVEShadow(on: root)
        polishSoftRotaryToolMossCrestMaterials(on: root)
    }

    private static func addCVEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRotaryToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVEStems(on root: SCNNode) {
        if root.childNode(withName: "htCVEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRotaryToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRotaryToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVEBees(on root: SCNNode) {
        if root.childNode(withName: "htCVEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRotaryToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVEDew(on root: SCNNode) {
        if root.childNode(withName: "htCVEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRotaryToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRotaryToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRotaryToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVEStone(on root: SCNNode) {
        if root.childNode(withName: "htCVEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRotaryToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVESoil(on root: SCNNode) {
        if root.childNode(withName: "htCVESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRotaryToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVECloth(on root: SCNNode) {
        if root.childNode(withName: "htCVECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRotaryToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVEBase(on root: SCNNode) {
        if root.childNode(withName: "htCVEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRotaryToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRotaryToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRotaryToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

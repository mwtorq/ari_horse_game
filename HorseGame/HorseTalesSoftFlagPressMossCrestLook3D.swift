import SceneKit
import UIKit

/// Soft HT SoftFlagPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXEBlooms(on: root)
        addIXEStems(on: root)
        addIXELeaves(on: root)
        addIXEBees(on: root)
        addIXEDew(on: root)
        addIXEGrass(on: root)
        addIXEButterfly(on: root)
        addIXEStone(on: root)
        addIXESoil(on: root)
        addIXECloth(on: root)
        addIXEBase(on: root)
        addIXEShadow(on: root)
        polishSoftFlagPressMossCrestMaterials(on: root)
    }

    private static func addIXEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXEStems(on root: SCNNode) {
        if root.childNode(withName: "htIXEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXEBees(on root: SCNNode) {
        if root.childNode(withName: "htIXEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXEDew(on root: SCNNode) {
        if root.childNode(withName: "htIXEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXEStone(on root: SCNNode) {
        if root.childNode(withName: "htIXEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXESoil(on root: SCNNode) {
        if root.childNode(withName: "htIXESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXECloth(on root: SCNNode) {
        if root.childNode(withName: "htIXECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXEBase(on root: SCNNode) {
        if root.childNode(withName: "htIXEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlagPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

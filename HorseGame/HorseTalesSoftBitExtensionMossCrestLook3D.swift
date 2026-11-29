import SceneKit
import UIKit

/// Soft HT SoftBitExtensionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitExtensionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEEBlooms(on: root)
        addDEEStems(on: root)
        addDEELeaves(on: root)
        addDEEBees(on: root)
        addDEEDew(on: root)
        addDEEGrass(on: root)
        addDEEButterfly(on: root)
        addDEEStone(on: root)
        addDEESoil(on: root)
        addDEECloth(on: root)
        addDEEBase(on: root)
        addDEEShadow(on: root)
        polishSoftBitExtensionMossCrestMaterials(on: root)
    }

    private static func addDEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitExtensionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEEStems(on root: SCNNode) {
        if root.childNode(withName: "htDEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitExtensionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitExtensionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEEBees(on root: SCNNode) {
        if root.childNode(withName: "htDEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitExtensionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEEDew(on root: SCNNode) {
        if root.childNode(withName: "htDEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitExtensionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitExtensionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitExtensionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEEStone(on root: SCNNode) {
        if root.childNode(withName: "htDEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitExtensionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEESoil(on root: SCNNode) {
        if root.childNode(withName: "htDEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitExtensionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEECloth(on root: SCNNode) {
        if root.childNode(withName: "htDEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitExtensionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEEBase(on root: SCNNode) {
        if root.childNode(withName: "htDEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitExtensionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitExtensionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitExtensionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

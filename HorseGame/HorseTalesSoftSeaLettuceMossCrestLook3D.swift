import SceneKit
import UIKit

/// Soft HT SoftSeaLettuceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeaLettuceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZejBlooms(on: root)
        addZejStems(on: root)
        addZejLeaves(on: root)
        addZejBees(on: root)
        addZejDew(on: root)
        addZejGrass(on: root)
        addZejButterfly(on: root)
        addZejStone(on: root)
        addZejSoil(on: root)
        addZejCloth(on: root)
        addZejBase(on: root)
        addZejShadow(on: root)
        polishSoftSeaLettuceMossCrestMaterials(on: root)
    }

    private static func addZejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeaLettuceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZejStems(on root: SCNNode) {
        if root.childNode(withName: "htZejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeaLettuceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeaLettuceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZejBees(on root: SCNNode) {
        if root.childNode(withName: "htZejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeaLettuceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZejDew(on root: SCNNode) {
        if root.childNode(withName: "htZejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeaLettuceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZejGrass(on root: SCNNode) {
        if root.childNode(withName: "htZejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeaLettuceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeaLettuceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZejStone(on root: SCNNode) {
        if root.childNode(withName: "htZejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeaLettuceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZejSoil(on root: SCNNode) {
        if root.childNode(withName: "htZejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSeaLettuceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZejCloth(on root: SCNNode) {
        if root.childNode(withName: "htZejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSeaLettuceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZejBase(on root: SCNNode) {
        if root.childNode(withName: "htZejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSeaLettuceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZejShadow(on root: SCNNode) {
        if root.childNode(withName: "htZejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZejShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSeaLettuceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeaLettuceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

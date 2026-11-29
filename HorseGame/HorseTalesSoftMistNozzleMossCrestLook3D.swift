import SceneKit
import UIKit

/// Soft HT SoftMistNozzleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMistNozzleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNMBlooms(on: root)
        addDNMStems(on: root)
        addDNMLeaves(on: root)
        addDNMBees(on: root)
        addDNMDew(on: root)
        addDNMGrass(on: root)
        addDNMButterfly(on: root)
        addDNMStone(on: root)
        addDNMSoil(on: root)
        addDNMCloth(on: root)
        addDNMBase(on: root)
        addDNMShadow(on: root)
        polishSoftMistNozzleMossCrestMaterials(on: root)
    }

    private static func addDNMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMistNozzleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNMStems(on root: SCNNode) {
        if root.childNode(withName: "htDNMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMistNozzleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMistNozzleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNMBees(on root: SCNNode) {
        if root.childNode(withName: "htDNMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMistNozzleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNMDew(on root: SCNNode) {
        if root.childNode(withName: "htDNMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMistNozzleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMistNozzleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMistNozzleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNMStone(on root: SCNNode) {
        if root.childNode(withName: "htDNMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMistNozzleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMistNozzleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMistNozzleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNMBase(on root: SCNNode) {
        if root.childNode(withName: "htDNMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMistNozzleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMistNozzleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMistNozzleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

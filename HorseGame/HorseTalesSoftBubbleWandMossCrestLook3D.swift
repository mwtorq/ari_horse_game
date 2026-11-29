import SceneKit
import UIKit

/// Soft HT SoftBubbleWandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBubbleWandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFeiBlooms(on: root)
        addFeiStems(on: root)
        addFeiLeaves(on: root)
        addFeiBees(on: root)
        addFeiDew(on: root)
        addFeiGrass(on: root)
        addFeiButterfly(on: root)
        addFeiStone(on: root)
        addFeiSoil(on: root)
        addFeiCloth(on: root)
        addFeiBase(on: root)
        addFeiShadow(on: root)
        polishSoftBubbleWandMossCrestMaterials(on: root)
    }

    private static func addFeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBubbleWandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeiStems(on root: SCNNode) {
        if root.childNode(withName: "htFeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBubbleWandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBubbleWandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFeiBees(on root: SCNNode) {
        if root.childNode(withName: "htFeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBubbleWandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeiDew(on root: SCNNode) {
        if root.childNode(withName: "htFeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBubbleWandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBubbleWandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBubbleWandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeiStone(on root: SCNNode) {
        if root.childNode(withName: "htFeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBubbleWandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBubbleWandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBubbleWandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeiBase(on root: SCNNode) {
        if root.childNode(withName: "htFeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBubbleWandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBubbleWandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBubbleWandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

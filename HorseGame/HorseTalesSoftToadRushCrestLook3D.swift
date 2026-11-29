import SceneKit
import UIKit

/// Soft HT SoftToadRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToadRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEghBlooms(on: root)
        addEghStems(on: root)
        addEghLeaves(on: root)
        addEghBees(on: root)
        addEghDew(on: root)
        addEghGrass(on: root)
        addEghButterfly(on: root)
        addEghStone(on: root)
        addEghSoil(on: root)
        addEghCloth(on: root)
        addEghBase(on: root)
        addEghShadow(on: root)
        polishSoftToadRushCrestMaterials(on: root)
    }

    private static func addEghBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEghBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softToadRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEghStems(on root: SCNNode) {
        if root.childNode(withName: "htEghStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softToadRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEghLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEghLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softToadRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEghBees(on root: SCNNode) {
        if root.childNode(withName: "htEghBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softToadRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEghDew(on root: SCNNode) {
        if root.childNode(withName: "htEghDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softToadRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEghGrass(on root: SCNNode) {
        if root.childNode(withName: "htEghGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softToadRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEghButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEghButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softToadRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEghStone(on root: SCNNode) {
        if root.childNode(withName: "htEghStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softToadRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEghSoil(on root: SCNNode) {
        if root.childNode(withName: "htEghSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToadRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEghCloth(on root: SCNNode) {
        if root.childNode(withName: "htEghCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToadRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEghBase(on root: SCNNode) {
        if root.childNode(withName: "htEghBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToadRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEghShadow(on root: SCNNode) {
        if root.childNode(withName: "htEghShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEghShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softToadRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToadRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

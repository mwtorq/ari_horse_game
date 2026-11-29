import SceneKit
import UIKit

/// Soft HT SoftSkirtGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkirtGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBUZBlooms(on: root)
        addBUZStems(on: root)
        addBUZLeaves(on: root)
        addBUZBees(on: root)
        addBUZDew(on: root)
        addBUZGrass(on: root)
        addBUZButterfly(on: root)
        addBUZStone(on: root)
        addBUZSoil(on: root)
        addBUZCloth(on: root)
        addBUZBase(on: root)
        addBUZShadow(on: root)
        polishSoftSkirtGuardMossCrestMaterials(on: root)
    }

    private static func addBUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkirtGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUZStems(on root: SCNNode) {
        if root.childNode(withName: "htBUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkirtGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkirtGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBUZBees(on root: SCNNode) {
        if root.childNode(withName: "htBUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkirtGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUZDew(on root: SCNNode) {
        if root.childNode(withName: "htBUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkirtGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkirtGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkirtGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBUZStone(on root: SCNNode) {
        if root.childNode(withName: "htBUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkirtGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkirtGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkirtGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUZBase(on root: SCNNode) {
        if root.childNode(withName: "htBUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkirtGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBUZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkirtGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkirtGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

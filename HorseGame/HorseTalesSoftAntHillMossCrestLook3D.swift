import SceneKit
import UIKit

/// Soft HT SoftAntHillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntHillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGOBlooms(on: root)
        addBGOStems(on: root)
        addBGOLeaves(on: root)
        addBGOBees(on: root)
        addBGODew(on: root)
        addBGOGrass(on: root)
        addBGOButterfly(on: root)
        addBGOStone(on: root)
        addBGOSoil(on: root)
        addBGOCloth(on: root)
        addBGOBase(on: root)
        addBGOShadow(on: root)
        polishSoftAntHillMossCrestMaterials(on: root)
    }

    private static func addBGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntHillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGOStems(on root: SCNNode) {
        if root.childNode(withName: "htBGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntHillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntHillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGOBees(on root: SCNNode) {
        if root.childNode(withName: "htBGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntHillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGODew(on root: SCNNode) {
        if root.childNode(withName: "htBGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntHillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntHillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntHillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGOStone(on root: SCNNode) {
        if root.childNode(withName: "htBGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntHillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntHillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntHillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGOBase(on root: SCNNode) {
        if root.childNode(withName: "htBGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntHillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntHillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntHillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

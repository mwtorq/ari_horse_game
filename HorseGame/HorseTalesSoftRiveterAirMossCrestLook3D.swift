import SceneKit
import UIKit

/// Soft HT SoftRiveterAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiveterAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELEBlooms(on: root)
        addELEStems(on: root)
        addELELeaves(on: root)
        addELEBees(on: root)
        addELEDew(on: root)
        addELEGrass(on: root)
        addELEButterfly(on: root)
        addELEStone(on: root)
        addELESoil(on: root)
        addELECloth(on: root)
        addELEBase(on: root)
        addELEShadow(on: root)
        polishSoftRiveterAirMossCrestMaterials(on: root)
    }

    private static func addELEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiveterAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELEStems(on root: SCNNode) {
        if root.childNode(withName: "htELEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiveterAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELELeaves(on root: SCNNode) {
        if root.childNode(withName: "htELELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiveterAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELEBees(on root: SCNNode) {
        if root.childNode(withName: "htELEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiveterAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELEDew(on root: SCNNode) {
        if root.childNode(withName: "htELEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiveterAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELEGrass(on root: SCNNode) {
        if root.childNode(withName: "htELEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiveterAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiveterAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELEStone(on root: SCNNode) {
        if root.childNode(withName: "htELEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiveterAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELESoil(on root: SCNNode) {
        if root.childNode(withName: "htELESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiveterAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELECloth(on root: SCNNode) {
        if root.childNode(withName: "htELECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiveterAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELEBase(on root: SCNNode) {
        if root.childNode(withName: "htELEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiveterAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELEShadow(on root: SCNNode) {
        if root.childNode(withName: "htELEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiveterAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiveterAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

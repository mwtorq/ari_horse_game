import SceneKit
import UIKit

/// Soft HT SoftLoggingHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoggingHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYVBlooms(on: root)
        addBYVStems(on: root)
        addBYVLeaves(on: root)
        addBYVBees(on: root)
        addBYVDew(on: root)
        addBYVGrass(on: root)
        addBYVButterfly(on: root)
        addBYVStone(on: root)
        addBYVSoil(on: root)
        addBYVCloth(on: root)
        addBYVBase(on: root)
        addBYVShadow(on: root)
        polishSoftLoggingHarnessMossCrestMaterials(on: root)
    }

    private static func addBYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoggingHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYVStems(on root: SCNNode) {
        if root.childNode(withName: "htBYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoggingHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoggingHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYVBees(on root: SCNNode) {
        if root.childNode(withName: "htBYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoggingHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYVDew(on root: SCNNode) {
        if root.childNode(withName: "htBYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoggingHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoggingHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoggingHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYVStone(on root: SCNNode) {
        if root.childNode(withName: "htBYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoggingHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLoggingHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLoggingHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYVBase(on root: SCNNode) {
        if root.childNode(withName: "htBYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLoggingHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLoggingHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoggingHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

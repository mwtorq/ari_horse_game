import SceneKit
import UIKit

/// Soft HT SoftThymeMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThymeMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPejBlooms(on: root)
        addPejStems(on: root)
        addPejLeaves(on: root)
        addPejBees(on: root)
        addPejDew(on: root)
        addPejGrass(on: root)
        addPejButterfly(on: root)
        addPejStone(on: root)
        addPejSoil(on: root)
        addPejCloth(on: root)
        addPejBase(on: root)
        addPejShadow(on: root)
        polishSoftThymeMatMossCrestMaterials(on: root)
    }

    private static func addPejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThymeMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPejStems(on root: SCNNode) {
        if root.childNode(withName: "htPejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThymeMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThymeMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPejBees(on root: SCNNode) {
        if root.childNode(withName: "htPejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThymeMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPejDew(on root: SCNNode) {
        if root.childNode(withName: "htPejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThymeMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPejGrass(on root: SCNNode) {
        if root.childNode(withName: "htPejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThymeMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThymeMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPejStone(on root: SCNNode) {
        if root.childNode(withName: "htPejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThymeMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPejSoil(on root: SCNNode) {
        if root.childNode(withName: "htPejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThymeMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPejCloth(on root: SCNNode) {
        if root.childNode(withName: "htPejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThymeMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPejBase(on root: SCNNode) {
        if root.childNode(withName: "htPejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThymeMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPejShadow(on root: SCNNode) {
        if root.childNode(withName: "htPejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPejShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThymeMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThymeMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

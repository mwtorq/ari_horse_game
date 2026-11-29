import SceneKit
import UIKit

/// Soft HT SoftGrouseDrumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrouseDrumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBiqBlooms(on: root)
        addBiqStems(on: root)
        addBiqLeaves(on: root)
        addBiqBees(on: root)
        addBiqDew(on: root)
        addBiqGrass(on: root)
        addBiqButterfly(on: root)
        addBiqStone(on: root)
        addBiqSoil(on: root)
        addBiqCloth(on: root)
        addBiqBase(on: root)
        addBiqShadow(on: root)
        polishSoftGrouseDrumMossCrestMaterials(on: root)
    }

    private static func addBiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrouseDrumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBiqStems(on root: SCNNode) {
        if root.childNode(withName: "htBiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrouseDrumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrouseDrumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBiqBees(on root: SCNNode) {
        if root.childNode(withName: "htBiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrouseDrumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBiqDew(on root: SCNNode) {
        if root.childNode(withName: "htBiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrouseDrumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htBiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrouseDrumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrouseDrumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBiqStone(on root: SCNNode) {
        if root.childNode(withName: "htBiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrouseDrumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htBiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrouseDrumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htBiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrouseDrumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBiqBase(on root: SCNNode) {
        if root.childNode(withName: "htBiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrouseDrumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htBiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBiqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrouseDrumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrouseDrumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

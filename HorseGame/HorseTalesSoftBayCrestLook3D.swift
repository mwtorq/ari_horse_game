import SceneKit
import UIKit

/// Soft HT SoftBayCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBayCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBazBlooms(on: root)
        addBazStems(on: root)
        addBazLeaves(on: root)
        addBazBees(on: root)
        addBazDew(on: root)
        addBazGrass(on: root)
        addBazButterfly(on: root)
        addBazStone(on: root)
        addBazSoil(on: root)
        addBazCloth(on: root)
        addBazBase(on: root)
        addBazShadow(on: root)
        polishSoftBayCrestMaterials(on: root)
    }

    private static func addBazBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBazBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBayCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBazStems(on root: SCNNode) {
        if root.childNode(withName: "htBazStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBayCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBazLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBazLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBayCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBazBees(on root: SCNNode) {
        if root.childNode(withName: "htBazBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBayCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBazDew(on root: SCNNode) {
        if root.childNode(withName: "htBazDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBayCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBazGrass(on root: SCNNode) {
        if root.childNode(withName: "htBazGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBayCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBazButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBazButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBayCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBazStone(on root: SCNNode) {
        if root.childNode(withName: "htBazStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBayCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBazSoil(on root: SCNNode) {
        if root.childNode(withName: "htBazSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBazCloth(on root: SCNNode) {
        if root.childNode(withName: "htBazCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBazBase(on root: SCNNode) {
        if root.childNode(withName: "htBazBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBazShadow(on root: SCNNode) {
        if root.childNode(withName: "htBazShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBazShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBayCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

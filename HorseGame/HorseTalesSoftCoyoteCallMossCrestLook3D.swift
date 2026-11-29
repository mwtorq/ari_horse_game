import SceneKit
import UIKit

/// Soft HT SoftCoyoteCallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoyoteCallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUiqBlooms(on: root)
        addUiqStems(on: root)
        addUiqLeaves(on: root)
        addUiqBees(on: root)
        addUiqDew(on: root)
        addUiqGrass(on: root)
        addUiqButterfly(on: root)
        addUiqStone(on: root)
        addUiqSoil(on: root)
        addUiqCloth(on: root)
        addUiqBase(on: root)
        addUiqShadow(on: root)
        polishSoftCoyoteCallMossCrestMaterials(on: root)
    }

    private static func addUiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoyoteCallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUiqStems(on root: SCNNode) {
        if root.childNode(withName: "htUiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoyoteCallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoyoteCallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUiqBees(on root: SCNNode) {
        if root.childNode(withName: "htUiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoyoteCallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUiqDew(on root: SCNNode) {
        if root.childNode(withName: "htUiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoyoteCallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htUiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoyoteCallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoyoteCallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUiqStone(on root: SCNNode) {
        if root.childNode(withName: "htUiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoyoteCallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htUiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoyoteCallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htUiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoyoteCallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUiqBase(on root: SCNNode) {
        if root.childNode(withName: "htUiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoyoteCallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htUiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoyoteCallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoyoteCallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftPasteTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasteTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAXBlooms(on: root)
        addBAXStems(on: root)
        addBAXLeaves(on: root)
        addBAXBees(on: root)
        addBAXDew(on: root)
        addBAXGrass(on: root)
        addBAXButterfly(on: root)
        addBAXStone(on: root)
        addBAXSoil(on: root)
        addBAXCloth(on: root)
        addBAXBase(on: root)
        addBAXShadow(on: root)
        polishSoftPasteTubeMossCrestMaterials(on: root)
    }

    private static func addBAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasteTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAXStems(on root: SCNNode) {
        if root.childNode(withName: "htBAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasteTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasteTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAXBees(on root: SCNNode) {
        if root.childNode(withName: "htBAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasteTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAXDew(on root: SCNNode) {
        if root.childNode(withName: "htBAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasteTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasteTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasteTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAXStone(on root: SCNNode) {
        if root.childNode(withName: "htBAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasteTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPasteTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPasteTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAXBase(on root: SCNNode) {
        if root.childNode(withName: "htBAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPasteTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPasteTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasteTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

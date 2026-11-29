import SceneKit
import UIKit

/// Soft HT SoftTrachyteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrachyteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYwiBlooms(on: root)
        addYwiStems(on: root)
        addYwiLeaves(on: root)
        addYwiBees(on: root)
        addYwiDew(on: root)
        addYwiGrass(on: root)
        addYwiButterfly(on: root)
        addYwiStone(on: root)
        addYwiSoil(on: root)
        addYwiCloth(on: root)
        addYwiBase(on: root)
        addYwiShadow(on: root)
        polishSoftTrachyteMossCrestMaterials(on: root)
    }

    private static func addYwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrachyteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwiStems(on root: SCNNode) {
        if root.childNode(withName: "htYwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrachyteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrachyteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYwiBees(on root: SCNNode) {
        if root.childNode(withName: "htYwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrachyteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwiDew(on root: SCNNode) {
        if root.childNode(withName: "htYwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrachyteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrachyteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrachyteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwiStone(on root: SCNNode) {
        if root.childNode(withName: "htYwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrachyteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrachyteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrachyteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwiBase(on root: SCNNode) {
        if root.childNode(withName: "htYwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrachyteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrachyteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrachyteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

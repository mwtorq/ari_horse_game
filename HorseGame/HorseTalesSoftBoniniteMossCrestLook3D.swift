import SceneKit
import UIKit

/// Soft HT SoftBoniniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoniniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDwiBlooms(on: root)
        addDwiStems(on: root)
        addDwiLeaves(on: root)
        addDwiBees(on: root)
        addDwiDew(on: root)
        addDwiGrass(on: root)
        addDwiButterfly(on: root)
        addDwiStone(on: root)
        addDwiSoil(on: root)
        addDwiCloth(on: root)
        addDwiBase(on: root)
        addDwiShadow(on: root)
        polishSoftBoniniteMossCrestMaterials(on: root)
    }

    private static func addDwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoniniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwiStems(on root: SCNNode) {
        if root.childNode(withName: "htDwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoniniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoniniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDwiBees(on root: SCNNode) {
        if root.childNode(withName: "htDwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoniniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwiDew(on root: SCNNode) {
        if root.childNode(withName: "htDwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoniniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoniniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoniniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDwiStone(on root: SCNNode) {
        if root.childNode(withName: "htDwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoniniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoniniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoniniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDwiBase(on root: SCNNode) {
        if root.childNode(withName: "htDwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoniniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDwiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoniniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoniniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

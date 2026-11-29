import SceneKit
import UIKit

/// Soft HT SoftCarabinerSnapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarabinerSnapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOQBlooms(on: root)
        addCOQStems(on: root)
        addCOQLeaves(on: root)
        addCOQBees(on: root)
        addCOQDew(on: root)
        addCOQGrass(on: root)
        addCOQButterfly(on: root)
        addCOQStone(on: root)
        addCOQSoil(on: root)
        addCOQCloth(on: root)
        addCOQBase(on: root)
        addCOQShadow(on: root)
        polishSoftCarabinerSnapMossCrestMaterials(on: root)
    }

    private static func addCOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarabinerSnapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOQStems(on root: SCNNode) {
        if root.childNode(withName: "htCOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarabinerSnapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarabinerSnapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOQBees(on root: SCNNode) {
        if root.childNode(withName: "htCOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarabinerSnapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOQDew(on root: SCNNode) {
        if root.childNode(withName: "htCOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarabinerSnapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarabinerSnapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarabinerSnapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOQStone(on root: SCNNode) {
        if root.childNode(withName: "htCOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarabinerSnapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCarabinerSnapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCarabinerSnapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOQBase(on root: SCNNode) {
        if root.childNode(withName: "htCOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCarabinerSnapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCarabinerSnapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarabinerSnapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftBuckleSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOZBlooms(on: root)
        addKOZStems(on: root)
        addKOZLeaves(on: root)
        addKOZBees(on: root)
        addKOZDew(on: root)
        addKOZGrass(on: root)
        addKOZButterfly(on: root)
        addKOZStone(on: root)
        addKOZSoil(on: root)
        addKOZCloth(on: root)
        addKOZBase(on: root)
        addKOZShadow(on: root)
        polishSoftBuckleSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKOZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOZStems(on root: SCNNode) {
        if root.childNode(withName: "htKOZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOZBees(on root: SCNNode) {
        if root.childNode(withName: "htKOZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOZDew(on root: SCNNode) {
        if root.childNode(withName: "htKOZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOZStone(on root: SCNNode) {
        if root.childNode(withName: "htKOZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOZBase(on root: SCNNode) {
        if root.childNode(withName: "htKOZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBuckleSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

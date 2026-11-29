import SceneKit
import UIKit

/// Soft HT SoftConwayBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConwayBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOYBlooms(on: root)
        addCOYStems(on: root)
        addCOYLeaves(on: root)
        addCOYBees(on: root)
        addCOYDew(on: root)
        addCOYGrass(on: root)
        addCOYButterfly(on: root)
        addCOYStone(on: root)
        addCOYSoil(on: root)
        addCOYCloth(on: root)
        addCOYBase(on: root)
        addCOYShadow(on: root)
        polishSoftConwayBuckleMossCrestMaterials(on: root)
    }

    private static func addCOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softConwayBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOYStems(on root: SCNNode) {
        if root.childNode(withName: "htCOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softConwayBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softConwayBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOYBees(on root: SCNNode) {
        if root.childNode(withName: "htCOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softConwayBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOYDew(on root: SCNNode) {
        if root.childNode(withName: "htCOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softConwayBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softConwayBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softConwayBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOYStone(on root: SCNNode) {
        if root.childNode(withName: "htCOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softConwayBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConwayBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConwayBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOYBase(on root: SCNNode) {
        if root.childNode(withName: "htCOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConwayBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softConwayBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConwayBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

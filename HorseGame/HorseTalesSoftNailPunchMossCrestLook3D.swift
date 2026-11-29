import SceneKit
import UIKit

/// Soft HT SoftNailPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNailPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCYBlooms(on: root)
        addCCYStems(on: root)
        addCCYLeaves(on: root)
        addCCYBees(on: root)
        addCCYDew(on: root)
        addCCYGrass(on: root)
        addCCYButterfly(on: root)
        addCCYStone(on: root)
        addCCYSoil(on: root)
        addCCYCloth(on: root)
        addCCYBase(on: root)
        addCCYShadow(on: root)
        polishSoftNailPunchMossCrestMaterials(on: root)
    }

    private static func addCCYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNailPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCYStems(on root: SCNNode) {
        if root.childNode(withName: "htCCYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNailPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNailPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCYBees(on root: SCNNode) {
        if root.childNode(withName: "htCCYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNailPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCYDew(on root: SCNNode) {
        if root.childNode(withName: "htCCYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNailPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNailPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNailPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCYStone(on root: SCNNode) {
        if root.childNode(withName: "htCCYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNailPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNailPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNailPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCYBase(on root: SCNNode) {
        if root.childNode(withName: "htCCYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNailPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNailPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNailPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

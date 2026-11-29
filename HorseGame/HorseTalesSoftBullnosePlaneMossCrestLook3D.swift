import SceneKit
import UIKit

/// Soft HT SoftBullnosePlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBullnosePlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCMBlooms(on: root)
        addDCMStems(on: root)
        addDCMLeaves(on: root)
        addDCMBees(on: root)
        addDCMDew(on: root)
        addDCMGrass(on: root)
        addDCMButterfly(on: root)
        addDCMStone(on: root)
        addDCMSoil(on: root)
        addDCMCloth(on: root)
        addDCMBase(on: root)
        addDCMShadow(on: root)
        polishSoftBullnosePlaneMossCrestMaterials(on: root)
    }

    private static func addDCMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBullnosePlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCMStems(on root: SCNNode) {
        if root.childNode(withName: "htDCMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBullnosePlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBullnosePlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCMBees(on root: SCNNode) {
        if root.childNode(withName: "htDCMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBullnosePlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCMDew(on root: SCNNode) {
        if root.childNode(withName: "htDCMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBullnosePlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBullnosePlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBullnosePlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCMStone(on root: SCNNode) {
        if root.childNode(withName: "htDCMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBullnosePlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBullnosePlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBullnosePlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCMBase(on root: SCNNode) {
        if root.childNode(withName: "htDCMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBullnosePlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBullnosePlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBullnosePlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

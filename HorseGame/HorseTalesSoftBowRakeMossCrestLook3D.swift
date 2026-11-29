import SceneKit
import UIKit

/// Soft HT SoftBowRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBowRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLSBlooms(on: root)
        addDLSStems(on: root)
        addDLSLeaves(on: root)
        addDLSBees(on: root)
        addDLSDew(on: root)
        addDLSGrass(on: root)
        addDLSButterfly(on: root)
        addDLSStone(on: root)
        addDLSSoil(on: root)
        addDLSCloth(on: root)
        addDLSBase(on: root)
        addDLSShadow(on: root)
        polishSoftBowRakeMossCrestMaterials(on: root)
    }

    private static func addDLSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBowRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLSStems(on root: SCNNode) {
        if root.childNode(withName: "htDLSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBowRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBowRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLSBees(on root: SCNNode) {
        if root.childNode(withName: "htDLSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBowRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLSDew(on root: SCNNode) {
        if root.childNode(withName: "htDLSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBowRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBowRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBowRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLSStone(on root: SCNNode) {
        if root.childNode(withName: "htDLSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBowRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBowRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBowRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLSBase(on root: SCNNode) {
        if root.childNode(withName: "htDLSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBowRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBowRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBowRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

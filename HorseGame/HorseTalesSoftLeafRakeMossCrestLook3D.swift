import SceneKit
import UIKit

/// Soft HT SoftLeafRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeafRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLRBlooms(on: root)
        addDLRStems(on: root)
        addDLRLeaves(on: root)
        addDLRBees(on: root)
        addDLRDew(on: root)
        addDLRGrass(on: root)
        addDLRButterfly(on: root)
        addDLRStone(on: root)
        addDLRSoil(on: root)
        addDLRCloth(on: root)
        addDLRBase(on: root)
        addDLRShadow(on: root)
        polishSoftLeafRakeMossCrestMaterials(on: root)
    }

    private static func addDLRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeafRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLRStems(on root: SCNNode) {
        if root.childNode(withName: "htDLRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeafRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeafRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLRBees(on root: SCNNode) {
        if root.childNode(withName: "htDLRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeafRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLRDew(on root: SCNNode) {
        if root.childNode(withName: "htDLRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeafRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeafRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeafRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLRStone(on root: SCNNode) {
        if root.childNode(withName: "htDLRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeafRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeafRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeafRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLRBase(on root: SCNNode) {
        if root.childNode(withName: "htDLRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeafRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeafRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeafRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

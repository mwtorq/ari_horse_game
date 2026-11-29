import SceneKit
import UIKit

/// Soft HT SoftTailgateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailgateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBLBlooms(on: root)
        addCBLStems(on: root)
        addCBLLeaves(on: root)
        addCBLBees(on: root)
        addCBLDew(on: root)
        addCBLGrass(on: root)
        addCBLButterfly(on: root)
        addCBLStone(on: root)
        addCBLSoil(on: root)
        addCBLCloth(on: root)
        addCBLBase(on: root)
        addCBLShadow(on: root)
        polishSoftTailgateMossCrestMaterials(on: root)
    }

    private static func addCBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailgateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBLStems(on root: SCNNode) {
        if root.childNode(withName: "htCBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailgateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailgateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBLBees(on root: SCNNode) {
        if root.childNode(withName: "htCBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailgateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBLDew(on root: SCNNode) {
        if root.childNode(withName: "htCBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailgateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailgateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailgateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBLStone(on root: SCNNode) {
        if root.childNode(withName: "htCBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailgateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailgateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailgateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBLBase(on root: SCNNode) {
        if root.childNode(withName: "htCBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailgateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailgateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailgateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

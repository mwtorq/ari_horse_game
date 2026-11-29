import SceneKit
import UIKit

/// Soft HT SoftButtonBraidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButtonBraidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSLBlooms(on: root)
        addFSLStems(on: root)
        addFSLLeaves(on: root)
        addFSLBees(on: root)
        addFSLDew(on: root)
        addFSLGrass(on: root)
        addFSLButterfly(on: root)
        addFSLStone(on: root)
        addFSLSoil(on: root)
        addFSLCloth(on: root)
        addFSLBase(on: root)
        addFSLShadow(on: root)
        polishSoftButtonBraidBarnMossCrestMaterials(on: root)
    }

    private static func addFSLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softButtonBraidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSLStems(on root: SCNNode) {
        if root.childNode(withName: "htFSLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softButtonBraidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softButtonBraidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSLBees(on root: SCNNode) {
        if root.childNode(withName: "htFSLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softButtonBraidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSLDew(on root: SCNNode) {
        if root.childNode(withName: "htFSLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softButtonBraidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softButtonBraidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softButtonBraidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSLStone(on root: SCNNode) {
        if root.childNode(withName: "htFSLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softButtonBraidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonBraidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonBraidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSLBase(on root: SCNNode) {
        if root.childNode(withName: "htFSLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonBraidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softButtonBraidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButtonBraidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

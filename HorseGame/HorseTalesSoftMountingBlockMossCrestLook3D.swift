import SceneKit
import UIKit

/// Soft HT SoftMountingBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMountingBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATLBlooms(on: root)
        addATLStems(on: root)
        addATLLeaves(on: root)
        addATLBees(on: root)
        addATLDew(on: root)
        addATLGrass(on: root)
        addATLButterfly(on: root)
        addATLStone(on: root)
        addATLSoil(on: root)
        addATLCloth(on: root)
        addATLBase(on: root)
        addATLShadow(on: root)
        polishSoftMountingBlockMossCrestMaterials(on: root)
    }

    private static func addATLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMountingBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATLStems(on root: SCNNode) {
        if root.childNode(withName: "htATLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMountingBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMountingBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATLBees(on root: SCNNode) {
        if root.childNode(withName: "htATLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMountingBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATLDew(on root: SCNNode) {
        if root.childNode(withName: "htATLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMountingBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATLGrass(on root: SCNNode) {
        if root.childNode(withName: "htATLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMountingBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMountingBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATLStone(on root: SCNNode) {
        if root.childNode(withName: "htATLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMountingBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATLSoil(on root: SCNNode) {
        if root.childNode(withName: "htATLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMountingBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATLCloth(on root: SCNNode) {
        if root.childNode(withName: "htATLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMountingBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATLBase(on root: SCNNode) {
        if root.childNode(withName: "htATLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMountingBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATLShadow(on root: SCNNode) {
        if root.childNode(withName: "htATLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMountingBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMountingBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftMarkingStampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarkingStampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBLBlooms(on: root)
        addDBLStems(on: root)
        addDBLLeaves(on: root)
        addDBLBees(on: root)
        addDBLDew(on: root)
        addDBLGrass(on: root)
        addDBLButterfly(on: root)
        addDBLStone(on: root)
        addDBLSoil(on: root)
        addDBLCloth(on: root)
        addDBLBase(on: root)
        addDBLShadow(on: root)
        polishSoftMarkingStampMossCrestMaterials(on: root)
    }

    private static func addDBLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarkingStampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBLStems(on root: SCNNode) {
        if root.childNode(withName: "htDBLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarkingStampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarkingStampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBLBees(on root: SCNNode) {
        if root.childNode(withName: "htDBLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarkingStampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBLDew(on root: SCNNode) {
        if root.childNode(withName: "htDBLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarkingStampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarkingStampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarkingStampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBLStone(on root: SCNNode) {
        if root.childNode(withName: "htDBLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarkingStampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarkingStampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarkingStampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBLBase(on root: SCNNode) {
        if root.childNode(withName: "htDBLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarkingStampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarkingStampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarkingStampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

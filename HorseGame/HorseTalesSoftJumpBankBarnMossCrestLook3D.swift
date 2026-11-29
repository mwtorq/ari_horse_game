import SceneKit
import UIKit

/// Soft HT SoftJumpBankBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpBankBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEKBlooms(on: root)
        addHEKStems(on: root)
        addHEKLeaves(on: root)
        addHEKBees(on: root)
        addHEKDew(on: root)
        addHEKGrass(on: root)
        addHEKButterfly(on: root)
        addHEKStone(on: root)
        addHEKSoil(on: root)
        addHEKCloth(on: root)
        addHEKBase(on: root)
        addHEKShadow(on: root)
        polishSoftJumpBankBarnMossCrestMaterials(on: root)
    }

    private static func addHEKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpBankBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEKStems(on root: SCNNode) {
        if root.childNode(withName: "htHEKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpBankBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpBankBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEKBees(on root: SCNNode) {
        if root.childNode(withName: "htHEKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpBankBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEKDew(on root: SCNNode) {
        if root.childNode(withName: "htHEKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpBankBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpBankBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpBankBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEKStone(on root: SCNNode) {
        if root.childNode(withName: "htHEKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpBankBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpBankBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpBankBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEKBase(on root: SCNNode) {
        if root.childNode(withName: "htHEKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpBankBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJumpBankBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpBankBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftBankJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBankJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOBBlooms(on: root)
        addFOBStems(on: root)
        addFOBLeaves(on: root)
        addFOBBees(on: root)
        addFOBDew(on: root)
        addFOBGrass(on: root)
        addFOBButterfly(on: root)
        addFOBStone(on: root)
        addFOBSoil(on: root)
        addFOBCloth(on: root)
        addFOBBase(on: root)
        addFOBShadow(on: root)
        polishSoftBankJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBankJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOBStems(on root: SCNNode) {
        if root.childNode(withName: "htFOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBankJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBankJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOBBees(on root: SCNNode) {
        if root.childNode(withName: "htFOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBankJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOBDew(on root: SCNNode) {
        if root.childNode(withName: "htFOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBankJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBankJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBankJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOBStone(on root: SCNNode) {
        if root.childNode(withName: "htFOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBankJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBankJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBankJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOBBase(on root: SCNNode) {
        if root.childNode(withName: "htFOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBankJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBankJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBankJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

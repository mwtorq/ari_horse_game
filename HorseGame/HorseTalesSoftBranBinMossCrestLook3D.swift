import SceneKit
import UIKit

/// Soft HT SoftBranBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBranBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSKBlooms(on: root)
        addBSKStems(on: root)
        addBSKLeaves(on: root)
        addBSKBees(on: root)
        addBSKDew(on: root)
        addBSKGrass(on: root)
        addBSKButterfly(on: root)
        addBSKStone(on: root)
        addBSKSoil(on: root)
        addBSKCloth(on: root)
        addBSKBase(on: root)
        addBSKShadow(on: root)
        polishSoftBranBinMossCrestMaterials(on: root)
    }

    private static func addBSKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBranBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSKStems(on root: SCNNode) {
        if root.childNode(withName: "htBSKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBranBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBranBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSKBees(on root: SCNNode) {
        if root.childNode(withName: "htBSKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBranBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSKDew(on root: SCNNode) {
        if root.childNode(withName: "htBSKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBranBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBranBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBranBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSKStone(on root: SCNNode) {
        if root.childNode(withName: "htBSKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBranBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBranBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBranBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSKBase(on root: SCNNode) {
        if root.childNode(withName: "htBSKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBranBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBranBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBranBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

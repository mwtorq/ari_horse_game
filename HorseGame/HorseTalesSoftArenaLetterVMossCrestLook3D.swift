import SceneKit
import UIKit

/// Soft HT SoftArenaLetterVMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterVMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNBBlooms(on: root)
        addFNBStems(on: root)
        addFNBLeaves(on: root)
        addFNBBees(on: root)
        addFNBDew(on: root)
        addFNBGrass(on: root)
        addFNBButterfly(on: root)
        addFNBStone(on: root)
        addFNBSoil(on: root)
        addFNBCloth(on: root)
        addFNBBase(on: root)
        addFNBShadow(on: root)
        polishSoftArenaLetterVMossCrestMaterials(on: root)
    }

    private static func addFNBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterVMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNBStems(on root: SCNNode) {
        if root.childNode(withName: "htFNBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterVMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterVMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNBBees(on root: SCNNode) {
        if root.childNode(withName: "htFNBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterVMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNBDew(on root: SCNNode) {
        if root.childNode(withName: "htFNBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterVMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterVMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterVMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNBStone(on root: SCNNode) {
        if root.childNode(withName: "htFNBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterVMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softArenaLetterVMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softArenaLetterVMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNBBase(on root: SCNNode) {
        if root.childNode(withName: "htFNBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softArenaLetterVMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softArenaLetterVMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterVMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

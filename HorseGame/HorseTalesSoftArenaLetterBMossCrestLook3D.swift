import SceneKit
import UIKit

/// Soft HT SoftArenaLetterBMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterBMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMRBlooms(on: root)
        addFMRStems(on: root)
        addFMRLeaves(on: root)
        addFMRBees(on: root)
        addFMRDew(on: root)
        addFMRGrass(on: root)
        addFMRButterfly(on: root)
        addFMRStone(on: root)
        addFMRSoil(on: root)
        addFMRCloth(on: root)
        addFMRBase(on: root)
        addFMRShadow(on: root)
        polishSoftArenaLetterBMossCrestMaterials(on: root)
    }

    private static func addFMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterBMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMRStems(on root: SCNNode) {
        if root.childNode(withName: "htFMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterBMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterBMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMRBees(on root: SCNNode) {
        if root.childNode(withName: "htFMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterBMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMRDew(on root: SCNNode) {
        if root.childNode(withName: "htFMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterBMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterBMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterBMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMRStone(on root: SCNNode) {
        if root.childNode(withName: "htFMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterBMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArenaLetterBMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArenaLetterBMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMRBase(on root: SCNNode) {
        if root.childNode(withName: "htFMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArenaLetterBMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArenaLetterBMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterBMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

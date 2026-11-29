import SceneKit
import UIKit

/// Soft HT SoftCreeperBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreeperBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECLBlooms(on: root)
        addECLStems(on: root)
        addECLLeaves(on: root)
        addECLBees(on: root)
        addECLDew(on: root)
        addECLGrass(on: root)
        addECLButterfly(on: root)
        addECLStone(on: root)
        addECLSoil(on: root)
        addECLCloth(on: root)
        addECLBase(on: root)
        addECLShadow(on: root)
        polishSoftCreeperBoardMossCrestMaterials(on: root)
    }

    private static func addECLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreeperBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECLStems(on root: SCNNode) {
        if root.childNode(withName: "htECLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreeperBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreeperBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECLBees(on root: SCNNode) {
        if root.childNode(withName: "htECLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreeperBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECLDew(on root: SCNNode) {
        if root.childNode(withName: "htECLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreeperBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECLGrass(on root: SCNNode) {
        if root.childNode(withName: "htECLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreeperBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreeperBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECLStone(on root: SCNNode) {
        if root.childNode(withName: "htECLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreeperBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECLSoil(on root: SCNNode) {
        if root.childNode(withName: "htECLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreeperBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECLCloth(on root: SCNNode) {
        if root.childNode(withName: "htECLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreeperBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECLBase(on root: SCNNode) {
        if root.childNode(withName: "htECLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreeperBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECLShadow(on root: SCNNode) {
        if root.childNode(withName: "htECLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCreeperBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreeperBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

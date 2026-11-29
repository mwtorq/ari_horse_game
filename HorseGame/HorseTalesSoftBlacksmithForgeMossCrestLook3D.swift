import SceneKit
import UIKit

/// Soft HT SoftBlacksmithForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlacksmithForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASMBlooms(on: root)
        addASMStems(on: root)
        addASMLeaves(on: root)
        addASMBees(on: root)
        addASMDew(on: root)
        addASMGrass(on: root)
        addASMButterfly(on: root)
        addASMStone(on: root)
        addASMSoil(on: root)
        addASMCloth(on: root)
        addASMBase(on: root)
        addASMShadow(on: root)
        polishSoftBlacksmithForgeMossCrestMaterials(on: root)
    }

    private static func addASMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlacksmithForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASMStems(on root: SCNNode) {
        if root.childNode(withName: "htASMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlacksmithForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlacksmithForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASMBees(on root: SCNNode) {
        if root.childNode(withName: "htASMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlacksmithForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASMDew(on root: SCNNode) {
        if root.childNode(withName: "htASMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlacksmithForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASMGrass(on root: SCNNode) {
        if root.childNode(withName: "htASMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlacksmithForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlacksmithForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASMStone(on root: SCNNode) {
        if root.childNode(withName: "htASMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlacksmithForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASMSoil(on root: SCNNode) {
        if root.childNode(withName: "htASMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlacksmithForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASMCloth(on root: SCNNode) {
        if root.childNode(withName: "htASMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlacksmithForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASMBase(on root: SCNNode) {
        if root.childNode(withName: "htASMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlacksmithForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASMShadow(on root: SCNNode) {
        if root.childNode(withName: "htASMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlacksmithForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlacksmithForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

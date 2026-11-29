import SceneKit
import UIKit

/// Soft HT SoftEasyOutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEasyOutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEYBlooms(on: root)
        addEEYStems(on: root)
        addEEYLeaves(on: root)
        addEEYBees(on: root)
        addEEYDew(on: root)
        addEEYGrass(on: root)
        addEEYButterfly(on: root)
        addEEYStone(on: root)
        addEEYSoil(on: root)
        addEEYCloth(on: root)
        addEEYBase(on: root)
        addEEYShadow(on: root)
        polishSoftEasyOutMossCrestMaterials(on: root)
    }

    private static func addEEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEasyOutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEYStems(on root: SCNNode) {
        if root.childNode(withName: "htEEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEasyOutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEasyOutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEYBees(on root: SCNNode) {
        if root.childNode(withName: "htEEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEasyOutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEYDew(on root: SCNNode) {
        if root.childNode(withName: "htEEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEasyOutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEasyOutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEasyOutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEYStone(on root: SCNNode) {
        if root.childNode(withName: "htEEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEasyOutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEasyOutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEasyOutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEYBase(on root: SCNNode) {
        if root.childNode(withName: "htEEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEasyOutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEasyOutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEasyOutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

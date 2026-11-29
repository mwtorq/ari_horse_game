import SceneKit
import UIKit

/// Soft HT SoftLayoutDyeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLayoutDyeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFXBlooms(on: root)
        addEFXStems(on: root)
        addEFXLeaves(on: root)
        addEFXBees(on: root)
        addEFXDew(on: root)
        addEFXGrass(on: root)
        addEFXButterfly(on: root)
        addEFXStone(on: root)
        addEFXSoil(on: root)
        addEFXCloth(on: root)
        addEFXBase(on: root)
        addEFXShadow(on: root)
        polishSoftLayoutDyeMossCrestMaterials(on: root)
    }

    private static func addEFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLayoutDyeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFXStems(on root: SCNNode) {
        if root.childNode(withName: "htEFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLayoutDyeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLayoutDyeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFXBees(on root: SCNNode) {
        if root.childNode(withName: "htEFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLayoutDyeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFXDew(on root: SCNNode) {
        if root.childNode(withName: "htEFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLayoutDyeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLayoutDyeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLayoutDyeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFXStone(on root: SCNNode) {
        if root.childNode(withName: "htEFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLayoutDyeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLayoutDyeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLayoutDyeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFXBase(on root: SCNNode) {
        if root.childNode(withName: "htEFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLayoutDyeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLayoutDyeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLayoutDyeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

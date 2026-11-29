import SceneKit
import UIKit

/// Soft HT SoftRustEncapsulatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRustEncapsulatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQXBlooms(on: root)
        addEQXStems(on: root)
        addEQXLeaves(on: root)
        addEQXBees(on: root)
        addEQXDew(on: root)
        addEQXGrass(on: root)
        addEQXButterfly(on: root)
        addEQXStone(on: root)
        addEQXSoil(on: root)
        addEQXCloth(on: root)
        addEQXBase(on: root)
        addEQXShadow(on: root)
        polishSoftRustEncapsulatorMossCrestMaterials(on: root)
    }

    private static func addEQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRustEncapsulatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQXStems(on root: SCNNode) {
        if root.childNode(withName: "htEQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRustEncapsulatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRustEncapsulatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQXBees(on root: SCNNode) {
        if root.childNode(withName: "htEQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRustEncapsulatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQXDew(on root: SCNNode) {
        if root.childNode(withName: "htEQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRustEncapsulatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRustEncapsulatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRustEncapsulatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQXStone(on root: SCNNode) {
        if root.childNode(withName: "htEQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRustEncapsulatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRustEncapsulatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRustEncapsulatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQXBase(on root: SCNNode) {
        if root.childNode(withName: "htEQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRustEncapsulatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRustEncapsulatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRustEncapsulatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

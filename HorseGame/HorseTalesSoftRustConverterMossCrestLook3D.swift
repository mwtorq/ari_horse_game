import SceneKit
import UIKit

/// Soft HT SoftRustConverterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRustConverterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQWBlooms(on: root)
        addEQWStems(on: root)
        addEQWLeaves(on: root)
        addEQWBees(on: root)
        addEQWDew(on: root)
        addEQWGrass(on: root)
        addEQWButterfly(on: root)
        addEQWStone(on: root)
        addEQWSoil(on: root)
        addEQWCloth(on: root)
        addEQWBase(on: root)
        addEQWShadow(on: root)
        polishSoftRustConverterMossCrestMaterials(on: root)
    }

    private static func addEQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRustConverterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQWStems(on root: SCNNode) {
        if root.childNode(withName: "htEQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRustConverterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRustConverterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQWBees(on root: SCNNode) {
        if root.childNode(withName: "htEQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRustConverterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQWDew(on root: SCNNode) {
        if root.childNode(withName: "htEQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRustConverterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRustConverterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRustConverterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQWStone(on root: SCNNode) {
        if root.childNode(withName: "htEQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRustConverterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRustConverterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRustConverterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQWBase(on root: SCNNode) {
        if root.childNode(withName: "htEQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRustConverterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRustConverterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRustConverterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

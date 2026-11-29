import SceneKit
import UIKit

/// Soft HT SoftJumperCablesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumperCablesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECFBlooms(on: root)
        addECFStems(on: root)
        addECFLeaves(on: root)
        addECFBees(on: root)
        addECFDew(on: root)
        addECFGrass(on: root)
        addECFButterfly(on: root)
        addECFStone(on: root)
        addECFSoil(on: root)
        addECFCloth(on: root)
        addECFBase(on: root)
        addECFShadow(on: root)
        polishSoftJumperCablesMossCrestMaterials(on: root)
    }

    private static func addECFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumperCablesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECFStems(on root: SCNNode) {
        if root.childNode(withName: "htECFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumperCablesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumperCablesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECFBees(on root: SCNNode) {
        if root.childNode(withName: "htECFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumperCablesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECFDew(on root: SCNNode) {
        if root.childNode(withName: "htECFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumperCablesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECFGrass(on root: SCNNode) {
        if root.childNode(withName: "htECFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumperCablesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumperCablesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECFStone(on root: SCNNode) {
        if root.childNode(withName: "htECFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumperCablesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECFSoil(on root: SCNNode) {
        if root.childNode(withName: "htECFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumperCablesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECFCloth(on root: SCNNode) {
        if root.childNode(withName: "htECFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumperCablesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECFBase(on root: SCNNode) {
        if root.childNode(withName: "htECFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumperCablesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECFShadow(on root: SCNNode) {
        if root.childNode(withName: "htECFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJumperCablesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumperCablesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftSprayWandRustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSprayWandRustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERFBlooms(on: root)
        addERFStems(on: root)
        addERFLeaves(on: root)
        addERFBees(on: root)
        addERFDew(on: root)
        addERFGrass(on: root)
        addERFButterfly(on: root)
        addERFStone(on: root)
        addERFSoil(on: root)
        addERFCloth(on: root)
        addERFBase(on: root)
        addERFShadow(on: root)
        polishSoftSprayWandRustMossCrestMaterials(on: root)
    }

    private static func addERFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSprayWandRustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERFStems(on root: SCNNode) {
        if root.childNode(withName: "htERFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSprayWandRustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSprayWandRustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERFBees(on root: SCNNode) {
        if root.childNode(withName: "htERFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSprayWandRustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERFDew(on root: SCNNode) {
        if root.childNode(withName: "htERFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSprayWandRustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERFGrass(on root: SCNNode) {
        if root.childNode(withName: "htERFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSprayWandRustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSprayWandRustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERFStone(on root: SCNNode) {
        if root.childNode(withName: "htERFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSprayWandRustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERFSoil(on root: SCNNode) {
        if root.childNode(withName: "htERFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSprayWandRustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERFCloth(on root: SCNNode) {
        if root.childNode(withName: "htERFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSprayWandRustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERFBase(on root: SCNNode) {
        if root.childNode(withName: "htERFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSprayWandRustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERFShadow(on root: SCNNode) {
        if root.childNode(withName: "htERFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSprayWandRustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSprayWandRustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

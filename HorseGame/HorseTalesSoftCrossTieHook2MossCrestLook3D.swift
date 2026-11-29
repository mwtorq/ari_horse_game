import SceneKit
import UIKit

/// Soft HT SoftCrossTieHook2MossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieHook2MossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDFBlooms(on: root)
        addHDFStems(on: root)
        addHDFLeaves(on: root)
        addHDFBees(on: root)
        addHDFDew(on: root)
        addHDFGrass(on: root)
        addHDFButterfly(on: root)
        addHDFStone(on: root)
        addHDFSoil(on: root)
        addHDFCloth(on: root)
        addHDFBase(on: root)
        addHDFShadow(on: root)
        polishSoftCrossTieHook2MossCrestMaterials(on: root)
    }

    private static func addHDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieHook2MossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDFStems(on root: SCNNode) {
        if root.childNode(withName: "htHDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieHook2MossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieHook2MossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDFBees(on root: SCNNode) {
        if root.childNode(withName: "htHDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieHook2MossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDFDew(on root: SCNNode) {
        if root.childNode(withName: "htHDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieHook2MossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieHook2MossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieHook2MossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDFStone(on root: SCNNode) {
        if root.childNode(withName: "htHDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieHook2MossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieHook2MossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieHook2MossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDFBase(on root: SCNNode) {
        if root.childNode(withName: "htHDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieHook2MossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrossTieHook2MossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieHook2MossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftClipperCordBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClipperCordBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSABlooms(on: root)
        addFSAStems(on: root)
        addFSALeaves(on: root)
        addFSABees(on: root)
        addFSADew(on: root)
        addFSAGrass(on: root)
        addFSAButterfly(on: root)
        addFSAStone(on: root)
        addFSASoil(on: root)
        addFSACloth(on: root)
        addFSABase(on: root)
        addFSAShadow(on: root)
        polishSoftClipperCordBarnMossCrestMaterials(on: root)
    }

    private static func addFSABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softClipperCordBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSAStems(on root: SCNNode) {
        if root.childNode(withName: "htFSAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softClipperCordBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softClipperCordBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSABees(on root: SCNNode) {
        if root.childNode(withName: "htFSABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softClipperCordBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSADew(on root: SCNNode) {
        if root.childNode(withName: "htFSADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softClipperCordBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softClipperCordBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softClipperCordBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSAStone(on root: SCNNode) {
        if root.childNode(withName: "htFSAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softClipperCordBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSASoil(on root: SCNNode) {
        if root.childNode(withName: "htFSASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClipperCordBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSACloth(on root: SCNNode) {
        if root.childNode(withName: "htFSACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClipperCordBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSABase(on root: SCNNode) {
        if root.childNode(withName: "htFSABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClipperCordBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softClipperCordBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClipperCordBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

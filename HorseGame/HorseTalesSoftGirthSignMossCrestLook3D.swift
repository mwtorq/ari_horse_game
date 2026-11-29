import SceneKit
import UIKit

/// Soft HT SoftGirthSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWABlooms(on: root)
        addHWAStems(on: root)
        addHWALeaves(on: root)
        addHWABees(on: root)
        addHWADew(on: root)
        addHWAGrass(on: root)
        addHWAButterfly(on: root)
        addHWAStone(on: root)
        addHWASoil(on: root)
        addHWACloth(on: root)
        addHWABase(on: root)
        addHWAShadow(on: root)
        polishSoftGirthSignMossCrestMaterials(on: root)
    }

    private static func addHWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWAStems(on root: SCNNode) {
        if root.childNode(withName: "htHWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWABees(on root: SCNNode) {
        if root.childNode(withName: "htHWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWADew(on root: SCNNode) {
        if root.childNode(withName: "htHWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWAStone(on root: SCNNode) {
        if root.childNode(withName: "htHWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWASoil(on root: SCNNode) {
        if root.childNode(withName: "htHWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWACloth(on root: SCNNode) {
        if root.childNode(withName: "htHWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWABase(on root: SCNNode) {
        if root.childNode(withName: "htHWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGirthSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

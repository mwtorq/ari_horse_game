import SceneKit
import UIKit

/// Soft HT SoftChineseOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChineseOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQABlooms(on: root)
        addBQAStems(on: root)
        addBQALeaves(on: root)
        addBQABees(on: root)
        addBQADew(on: root)
        addBQAGrass(on: root)
        addBQAButterfly(on: root)
        addBQAStone(on: root)
        addBQASoil(on: root)
        addBQACloth(on: root)
        addBQABase(on: root)
        addBQAShadow(on: root)
        polishSoftChineseOwlMossCrestMaterials(on: root)
    }

    private static func addBQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChineseOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQAStems(on root: SCNNode) {
        if root.childNode(withName: "htBQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChineseOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChineseOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQABees(on root: SCNNode) {
        if root.childNode(withName: "htBQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChineseOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQADew(on root: SCNNode) {
        if root.childNode(withName: "htBQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChineseOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChineseOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChineseOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQAStone(on root: SCNNode) {
        if root.childNode(withName: "htBQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChineseOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQASoil(on root: SCNNode) {
        if root.childNode(withName: "htBQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChineseOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQACloth(on root: SCNNode) {
        if root.childNode(withName: "htBQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChineseOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQABase(on root: SCNNode) {
        if root.childNode(withName: "htBQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChineseOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChineseOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChineseOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

import SceneKit
import UIKit

/// Soft HT SoftSaddleWoolPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleWoolPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQABlooms(on: root)
        addHQAStems(on: root)
        addHQALeaves(on: root)
        addHQABees(on: root)
        addHQADew(on: root)
        addHQAGrass(on: root)
        addHQAButterfly(on: root)
        addHQAStone(on: root)
        addHQASoil(on: root)
        addHQACloth(on: root)
        addHQABase(on: root)
        addHQAShadow(on: root)
        polishSoftSaddleWoolPadMossCrestMaterials(on: root)
    }

    private static func addHQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleWoolPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQAStems(on root: SCNNode) {
        if root.childNode(withName: "htHQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleWoolPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleWoolPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQABees(on root: SCNNode) {
        if root.childNode(withName: "htHQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleWoolPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQADew(on root: SCNNode) {
        if root.childNode(withName: "htHQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleWoolPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleWoolPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleWoolPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQAStone(on root: SCNNode) {
        if root.childNode(withName: "htHQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleWoolPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQASoil(on root: SCNNode) {
        if root.childNode(withName: "htHQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleWoolPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQACloth(on root: SCNNode) {
        if root.childNode(withName: "htHQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleWoolPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQABase(on root: SCNNode) {
        if root.childNode(withName: "htHQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleWoolPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSaddleWoolPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleWoolPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

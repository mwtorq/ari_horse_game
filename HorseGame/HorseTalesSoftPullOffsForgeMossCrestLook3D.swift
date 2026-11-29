import SceneKit
import UIKit

/// Soft HT SoftPullOffsForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPullOffsForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZABlooms(on: root)
        addEZAStems(on: root)
        addEZALeaves(on: root)
        addEZABees(on: root)
        addEZADew(on: root)
        addEZAGrass(on: root)
        addEZAButterfly(on: root)
        addEZAStone(on: root)
        addEZASoil(on: root)
        addEZACloth(on: root)
        addEZABase(on: root)
        addEZAShadow(on: root)
        polishSoftPullOffsForgeMossCrestMaterials(on: root)
    }

    private static func addEZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPullOffsForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZAStems(on root: SCNNode) {
        if root.childNode(withName: "htEZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPullOffsForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPullOffsForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZABees(on root: SCNNode) {
        if root.childNode(withName: "htEZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPullOffsForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZADew(on root: SCNNode) {
        if root.childNode(withName: "htEZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPullOffsForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPullOffsForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPullOffsForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZAStone(on root: SCNNode) {
        if root.childNode(withName: "htEZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPullOffsForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZASoil(on root: SCNNode) {
        if root.childNode(withName: "htEZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPullOffsForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZACloth(on root: SCNNode) {
        if root.childNode(withName: "htEZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPullOffsForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZABase(on root: SCNNode) {
        if root.childNode(withName: "htEZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPullOffsForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPullOffsForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPullOffsForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

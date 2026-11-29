import SceneKit
import UIKit

/// Soft HT SoftPodiumSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZABlooms(on: root)
        addIZAStems(on: root)
        addIZALeaves(on: root)
        addIZABees(on: root)
        addIZADew(on: root)
        addIZAGrass(on: root)
        addIZAButterfly(on: root)
        addIZAStone(on: root)
        addIZASoil(on: root)
        addIZACloth(on: root)
        addIZABase(on: root)
        addIZAShadow(on: root)
        polishSoftPodiumSprayMossCrestMaterials(on: root)
    }

    private static func addIZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZAStems(on root: SCNNode) {
        if root.childNode(withName: "htIZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZABees(on root: SCNNode) {
        if root.childNode(withName: "htIZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZADew(on root: SCNNode) {
        if root.childNode(withName: "htIZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZAStone(on root: SCNNode) {
        if root.childNode(withName: "htIZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZASoil(on root: SCNNode) {
        if root.childNode(withName: "htIZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZACloth(on root: SCNNode) {
        if root.childNode(withName: "htIZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZABase(on root: SCNNode) {
        if root.childNode(withName: "htIZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

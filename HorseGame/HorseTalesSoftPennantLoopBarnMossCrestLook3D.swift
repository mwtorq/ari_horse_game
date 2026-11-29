import SceneKit
import UIKit

/// Soft HT SoftPennantLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWABlooms(on: root)
        addIWAStems(on: root)
        addIWALeaves(on: root)
        addIWABees(on: root)
        addIWADew(on: root)
        addIWAGrass(on: root)
        addIWAButterfly(on: root)
        addIWAStone(on: root)
        addIWASoil(on: root)
        addIWACloth(on: root)
        addIWABase(on: root)
        addIWAShadow(on: root)
        polishSoftPennantLoopBarnMossCrestMaterials(on: root)
    }

    private static func addIWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWAStems(on root: SCNNode) {
        if root.childNode(withName: "htIWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWABees(on root: SCNNode) {
        if root.childNode(withName: "htIWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWADew(on root: SCNNode) {
        if root.childNode(withName: "htIWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWAStone(on root: SCNNode) {
        if root.childNode(withName: "htIWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWASoil(on root: SCNNode) {
        if root.childNode(withName: "htIWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPennantLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWACloth(on root: SCNNode) {
        if root.childNode(withName: "htIWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPennantLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWABase(on root: SCNNode) {
        if root.childNode(withName: "htIWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPennantLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPennantLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

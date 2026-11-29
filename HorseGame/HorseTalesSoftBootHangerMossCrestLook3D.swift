import SceneKit
import UIKit

/// Soft HT SoftBootHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGABlooms(on: root)
        addIGAStems(on: root)
        addIGALeaves(on: root)
        addIGABees(on: root)
        addIGADew(on: root)
        addIGAGrass(on: root)
        addIGAButterfly(on: root)
        addIGAStone(on: root)
        addIGASoil(on: root)
        addIGACloth(on: root)
        addIGABase(on: root)
        addIGAShadow(on: root)
        polishSoftBootHangerMossCrestMaterials(on: root)
    }

    private static func addIGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGAStems(on root: SCNNode) {
        if root.childNode(withName: "htIGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGABees(on root: SCNNode) {
        if root.childNode(withName: "htIGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGADew(on root: SCNNode) {
        if root.childNode(withName: "htIGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGAStone(on root: SCNNode) {
        if root.childNode(withName: "htIGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGASoil(on root: SCNNode) {
        if root.childNode(withName: "htIGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGACloth(on root: SCNNode) {
        if root.childNode(withName: "htIGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGABase(on root: SCNNode) {
        if root.childNode(withName: "htIGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

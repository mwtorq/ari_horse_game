import SceneKit
import UIKit

/// Soft HT SoftLilyPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLilyPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIakBlooms(on: root)
        addIakStems(on: root)
        addIakLeaves(on: root)
        addIakBees(on: root)
        addIakDew(on: root)
        addIakGrass(on: root)
        addIakButterfly(on: root)
        addIakStone(on: root)
        addIakSoil(on: root)
        addIakCloth(on: root)
        addIakBase(on: root)
        addIakShadow(on: root)
        polishSoftLilyPadMossCrestMaterials(on: root)
    }

    private static func addIakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLilyPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIakStems(on root: SCNNode) {
        if root.childNode(withName: "htIakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLilyPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLilyPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIakBees(on root: SCNNode) {
        if root.childNode(withName: "htIakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLilyPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIakDew(on root: SCNNode) {
        if root.childNode(withName: "htIakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLilyPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIakGrass(on root: SCNNode) {
        if root.childNode(withName: "htIakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLilyPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLilyPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIakStone(on root: SCNNode) {
        if root.childNode(withName: "htIakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLilyPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIakSoil(on root: SCNNode) {
        if root.childNode(withName: "htIakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLilyPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIakCloth(on root: SCNNode) {
        if root.childNode(withName: "htIakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLilyPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIakBase(on root: SCNNode) {
        if root.childNode(withName: "htIakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLilyPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIakShadow(on root: SCNNode) {
        if root.childNode(withName: "htIakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIakShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLilyPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLilyPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

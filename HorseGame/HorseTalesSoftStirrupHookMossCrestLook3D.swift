import SceneKit
import UIKit

/// Soft HT SoftStirrupHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWPBlooms(on: root)
        addHWPStems(on: root)
        addHWPLeaves(on: root)
        addHWPBees(on: root)
        addHWPDew(on: root)
        addHWPGrass(on: root)
        addHWPButterfly(on: root)
        addHWPStone(on: root)
        addHWPSoil(on: root)
        addHWPCloth(on: root)
        addHWPBase(on: root)
        addHWPShadow(on: root)
        polishSoftStirrupHookMossCrestMaterials(on: root)
    }

    private static func addHWPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWPStems(on root: SCNNode) {
        if root.childNode(withName: "htHWPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWPBees(on root: SCNNode) {
        if root.childNode(withName: "htHWPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWPDew(on root: SCNNode) {
        if root.childNode(withName: "htHWPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWPStone(on root: SCNNode) {
        if root.childNode(withName: "htHWPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWPBase(on root: SCNNode) {
        if root.childNode(withName: "htHWPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

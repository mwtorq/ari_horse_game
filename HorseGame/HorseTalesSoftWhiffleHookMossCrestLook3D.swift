import SceneKit
import UIKit

/// Soft HT SoftWhiffleHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiffleHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBPBlooms(on: root)
        addCBPStems(on: root)
        addCBPLeaves(on: root)
        addCBPBees(on: root)
        addCBPDew(on: root)
        addCBPGrass(on: root)
        addCBPButterfly(on: root)
        addCBPStone(on: root)
        addCBPSoil(on: root)
        addCBPCloth(on: root)
        addCBPBase(on: root)
        addCBPShadow(on: root)
        polishSoftWhiffleHookMossCrestMaterials(on: root)
    }

    private static func addCBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiffleHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBPStems(on root: SCNNode) {
        if root.childNode(withName: "htCBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiffleHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiffleHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBPBees(on root: SCNNode) {
        if root.childNode(withName: "htCBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiffleHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBPDew(on root: SCNNode) {
        if root.childNode(withName: "htCBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiffleHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiffleHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiffleHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBPStone(on root: SCNNode) {
        if root.childNode(withName: "htCBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiffleHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWhiffleHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWhiffleHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBPBase(on root: SCNNode) {
        if root.childNode(withName: "htCBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWhiffleHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBPShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWhiffleHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiffleHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

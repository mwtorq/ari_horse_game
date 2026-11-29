import SceneKit
import UIKit

/// Soft HT SoftRimHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHIBlooms(on: root)
        addKHIStems(on: root)
        addKHILeaves(on: root)
        addKHIBees(on: root)
        addKHIDew(on: root)
        addKHIGrass(on: root)
        addKHIButterfly(on: root)
        addKHIStone(on: root)
        addKHISoil(on: root)
        addKHICloth(on: root)
        addKHIBase(on: root)
        addKHIShadow(on: root)
        polishSoftRimHookBarnMossCrestMaterials(on: root)
    }

    private static func addKHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHIStems(on root: SCNNode) {
        if root.childNode(withName: "htKHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHIBees(on root: SCNNode) {
        if root.childNode(withName: "htKHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHIDew(on root: SCNNode) {
        if root.childNode(withName: "htKHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHIStone(on root: SCNNode) {
        if root.childNode(withName: "htKHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHISoil(on root: SCNNode) {
        if root.childNode(withName: "htKHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHICloth(on root: SCNNode) {
        if root.childNode(withName: "htKHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHIBase(on root: SCNNode) {
        if root.childNode(withName: "htKHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

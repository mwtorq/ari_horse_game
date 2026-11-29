import SceneKit
import UIKit

/// Soft HT SoftPeelerHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeelerHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVRBlooms(on: root)
        addDVRStems(on: root)
        addDVRLeaves(on: root)
        addDVRBees(on: root)
        addDVRDew(on: root)
        addDVRGrass(on: root)
        addDVRButterfly(on: root)
        addDVRStone(on: root)
        addDVRSoil(on: root)
        addDVRCloth(on: root)
        addDVRBase(on: root)
        addDVRShadow(on: root)
        polishSoftPeelerHookMossCrestMaterials(on: root)
    }

    private static func addDVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeelerHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVRStems(on root: SCNNode) {
        if root.childNode(withName: "htDVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeelerHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeelerHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVRBees(on root: SCNNode) {
        if root.childNode(withName: "htDVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeelerHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVRDew(on root: SCNNode) {
        if root.childNode(withName: "htDVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeelerHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeelerHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeelerHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVRStone(on root: SCNNode) {
        if root.childNode(withName: "htDVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeelerHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeelerHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeelerHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVRBase(on root: SCNNode) {
        if root.childNode(withName: "htDVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeelerHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeelerHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeelerHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

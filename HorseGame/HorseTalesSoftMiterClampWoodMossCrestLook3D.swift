import SceneKit
import UIKit

/// Soft HT SoftMiterClampWoodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMiterClampWoodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHIBlooms(on: root)
        addEHIStems(on: root)
        addEHILeaves(on: root)
        addEHIBees(on: root)
        addEHIDew(on: root)
        addEHIGrass(on: root)
        addEHIButterfly(on: root)
        addEHIStone(on: root)
        addEHISoil(on: root)
        addEHICloth(on: root)
        addEHIBase(on: root)
        addEHIShadow(on: root)
        polishSoftMiterClampWoodMossCrestMaterials(on: root)
    }

    private static func addEHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMiterClampWoodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHIStems(on root: SCNNode) {
        if root.childNode(withName: "htEHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMiterClampWoodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMiterClampWoodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHIBees(on root: SCNNode) {
        if root.childNode(withName: "htEHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMiterClampWoodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHIDew(on root: SCNNode) {
        if root.childNode(withName: "htEHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMiterClampWoodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMiterClampWoodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMiterClampWoodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHIStone(on root: SCNNode) {
        if root.childNode(withName: "htEHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMiterClampWoodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHISoil(on root: SCNNode) {
        if root.childNode(withName: "htEHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMiterClampWoodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHICloth(on root: SCNNode) {
        if root.childNode(withName: "htEHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMiterClampWoodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHIBase(on root: SCNNode) {
        if root.childNode(withName: "htEHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMiterClampWoodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMiterClampWoodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMiterClampWoodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}

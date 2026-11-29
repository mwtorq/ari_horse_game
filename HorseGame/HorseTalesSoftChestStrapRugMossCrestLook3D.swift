import SceneKit
import UIKit

/// Soft HT SoftChestStrapRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChestStrapRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHIBlooms(on: root)
        addFHIStems(on: root)
        addFHILeaves(on: root)
        addFHIBees(on: root)
        addFHIDew(on: root)
        addFHIGrass(on: root)
        addFHIButterfly(on: root)
        addFHIStone(on: root)
        addFHISoil(on: root)
        addFHICloth(on: root)
        addFHIBase(on: root)
        addFHIShadow(on: root)
        polishSoftChestStrapRugMossCrestMaterials(on: root)
    }

    private static func addFHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChestStrapRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHIStems(on root: SCNNode) {
        if root.childNode(withName: "htFHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChestStrapRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChestStrapRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHIBees(on root: SCNNode) {
        if root.childNode(withName: "htFHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChestStrapRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHIDew(on root: SCNNode) {
        if root.childNode(withName: "htFHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChestStrapRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChestStrapRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChestStrapRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHIStone(on root: SCNNode) {
        if root.childNode(withName: "htFHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChestStrapRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHISoil(on root: SCNNode) {
        if root.childNode(withName: "htFHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChestStrapRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHICloth(on root: SCNNode) {
        if root.childNode(withName: "htFHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChestStrapRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHIBase(on root: SCNNode) {
        if root.childNode(withName: "htFHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChestStrapRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChestStrapRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChestStrapRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
